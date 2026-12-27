import { OnWorkerEvent, Processor, WorkerHost } from '@nestjs/bullmq';
import { Job, UnrecoverableError } from 'bullmq';
import {
  NotificationService,
  type PostCreated,
} from '../notifications.service';
import { Logger } from '@nestjs/common';

@Processor('notifications')
export class NotificationProcessor extends WorkerHost {
  constructor(private readonly service: NotificationService,
              private readonly logger = new Logger(NotificationProcessor.name)) {
                super();
              }

  @OnWorkerEvent('active')
  onActive(job: Job) {
    this.logger.log(
      `Job ${job.id} iniciado. Tentativa ${job.attemptsMade + 1}`,
    );
  }

  @OnWorkerEvent('completed')
  onCompleted(job: Job) {
    this.logger.log(`Job ${job.id} concluído`);
  }

  @OnWorkerEvent('failed')
  onFailed(job: Job | undefined, error: Error) {
    this.logger.error(
      `Job ${job?.id} falhou. Tentativa ${job?.attemptsMade}. ${error.message}`,
      error.stack,
    );
  }

  async process(job: Job<PostCreated>): Promise<void> {
    if (job.name !== 'post.created' || !job.data.eventId || !job.data.userId) {
      console.log('Entrou na exception do processor');
      throw new UnrecoverableError('Evento inválido ou sem destinatário');
    }

    await this.service.sendWhatsApp(
      job.data,
      job.attemptsMade + 1 >= (job.opts.attempts ?? 1),
    );
  }
}
