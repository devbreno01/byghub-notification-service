import { BullModule } from '@nestjs/bullmq';
import { Module } from '@nestjs/common';
import { TypeOrmModule } from '@nestjs/typeorm';
import { Notification } from '../notifications/entities/notification.entity'
import { NotificationProcessor } from 'src/modules/notifications/processors/notification.processor';
@Module({
  imports: [
    BullModule.registerQueue({
      name: 'notifications',
    }),
    /** registra repository e metadados da entidade, permitindo a injeção na service  */
    TypeOrmModule.forFeature([
      Notification,
    ])
  ],
  providers: [
    NotificationProcessor,
    
  ],
})
export class NotificationsModule {}
