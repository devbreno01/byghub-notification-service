import { Injectable } from '@nestjs/common';
import { NotificationRepository } from './repositories/notification.repository';
import { WhatsAppService } from './whatsapp/whatsapp.service';
import { DeliveryStatus } from './enums/delivery-status.enum';
import { AttemptStatus } from './entities/delivery-attempt.entity';

export interface PostCreated {
  postId: string;
  agencyId: number;
  clientId: number;
  userId: number;
  email: string;
  number: string;
  title: string;
  format: string;
  scheduledDate: string;
  eventId: string;
  url?: string;
}

@Injectable()
export class NotificationService {
  constructor(
    private readonly repository: NotificationRepository,
    private readonly whatsapp: WhatsAppService,
  ) {}

  async sendWhatsApp(data: PostCreated, lastAttempt: boolean) {

    const message = `O post “${data.title}” aguarda sua aprovação no BygHub.`;
    const delivery = await this.repository.prepare(data, message);
  
    if (delivery.status === DeliveryStatus.SENT) return;

    let providerId: string;
    try {
      providerId = await this.whatsapp.sendMessage(data.number, message);
    } catch (error) {
      await this.repository.finish(
        delivery.id,
        {
          status: AttemptStatus.FAILED,
          error_message:
            error instanceof Error ? error.message : 'Erro no envio',
          provider_message_id: null,
        },
        lastAttempt ? DeliveryStatus.FAILED : DeliveryStatus.PENDING,
      );
      throw error;
    }
    await this.repository.finish(
      delivery.id,
      {
        status: AttemptStatus.SUCCESS,
        provider_message_id: providerId,
        error_message: null,
      },
      DeliveryStatus.SENT,
    );
  }
}
