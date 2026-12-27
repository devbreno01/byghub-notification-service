import { Processor, WorkerHost } from '@nestjs/bullmq';
import { Job, UnrecoverableError } from 'bullmq';
import {
  NotificationService,
  type PostCreated,
} from '../notifications.service';

@Processor('notifications')
export class NotificationProcessor extends WorkerHost {
  constructor(private readonly service: NotificationService) {
    super();
  }

  async process(job: Job<PostCreated>): Promise<void> {
    console.log('job entrou no worker'); 
    console.log('job.name:', job.name);
    console.log('job.data:', job.data);
    if (job.name !== 'post.created' || !job.data.eventId || !job.data.userId) {
      throw new UnrecoverableError('Evento inválido ou sem destinatário');
    }
    await this.service.sendWhatsApp(
      job.data,
      job.attemptsMade + 1 >= (job.opts.attempts ?? 1),
    );
  }
}
