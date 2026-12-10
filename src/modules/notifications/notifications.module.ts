import { BullModule } from '@nestjs/bullmq';
import { Module } from '@nestjs/common';
import { NotificationProcessor } from 'src/modules/notifications/processors/notification.processor';
@Module({
  imports: [
    BullModule.registerQueue({
      name: 'notifications',
    }),
  ],
  providers: [
    NotificationProcessor,
  
  ],
})
export class NotificationsModule {}
