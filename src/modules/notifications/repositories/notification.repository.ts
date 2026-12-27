import { Injectable } from '@nestjs/common';
import { DataSource } from 'typeorm';
import { Notification } from '../entities/notification.entity';
import { NotificationDelivery } from '../entities/notification-delivery.entity';
import { DeliveryAttempt } from '../entities/delivery-attempt.entity';
import { DeliveryStatus } from '../enums/delivery-status.enum';
import { NotificationChannel } from '../enums/notification-channel.enum';
import type { PostCreated } from '../notifications.service';

@Injectable()
export class NotificationRepository {
  constructor(private readonly db: DataSource) {}

  prepare(data: PostCreated, message: string) {
    return this.db.transaction(async (tx) => {
      const { eventId, postId, scheduledDate, format, url } = data;

      await tx
        .createQueryBuilder()
        .insert()
        .into(Notification)
        .values({
          event_id: eventId,
          agency_id: data.agencyId,
          client_id: data.clientId,
          user_id: data.userId,
          title: data.title,
          message,
          event_type: 'post.created',
          payload: { eventId, postId, scheduledDate, format, url },
        })
        .orIgnore()
        .execute();

      const notification = await tx.findOneByOrFail(Notification, {
        event_id: eventId,
      });

      const where = {
        notification_id: notification.id,
        channel: NotificationChannel.WHATSAPP,
      };

      await tx
        .createQueryBuilder()
        .insert()
        .into(NotificationDelivery)
        .values({ ...where })
        .orIgnore()
        .execute();

      const delivery = await tx.findOneByOrFail(NotificationDelivery, where);
      
      if (delivery.status !== DeliveryStatus.SENT) {
        delivery.status = DeliveryStatus.PROCESSING;
        await tx.save(delivery);
      }
      return delivery;
    });
  }

  async finish(
    id: number,
    attempt: Pick<
      DeliveryAttempt,
      'status' | 'error_message' | 'provider_message_id'
    >,
    status: DeliveryStatus,
  ) {
    await this.db.transaction(async (tx) => {
      const delivery = await tx.findOneOrFail(NotificationDelivery, {
        where: { id },
        lock: { mode: 'pessimistic_write' },
      });
      const last = await tx.maximum(DeliveryAttempt, 'attempt_number', {
        delivery_id: id,
      });
      await tx.insert(DeliveryAttempt, {
        ...attempt,
        delivery_id: id,
        attempt_number: (last ?? 0) + 1,
      });
      if (delivery.status !== DeliveryStatus.SENT) {
        await tx.update(NotificationDelivery, id, {
          status,
          sent_at: status === DeliveryStatus.SENT ? new Date() : null,
        });
      }
    });
  }
}
