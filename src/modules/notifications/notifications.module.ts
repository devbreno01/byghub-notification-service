import { BullModule } from '@nestjs/bullmq';
import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Notification } from './entities/notification.entity';
import { NotificationDelivery } from './entities/notification-delivery.entity';
import { DeliveryAttempt } from './entities/delivery-attempt.entity';
import { NotificationProcessor } from './processors/notification.processor';
import { NotificationRepository } from './repositories/notification.repository';
import { NotificationService } from './notifications.service';
import { WhatsAppService } from './whatsapp/whatsapp.service';

@Module({
  imports: [
    BullModule.registerQueue({ name: 'notifications' }),
    TypeOrmModule.forFeature([
      Notification,
      NotificationDelivery,
      DeliveryAttempt,
    ]),
  ],
  providers: [
    NotificationProcessor,
    NotificationRepository,
    NotificationService,
    WhatsAppService,
  ],
})
export class NotificationsModule {}
