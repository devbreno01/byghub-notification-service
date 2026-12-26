import { Injectable } from "@nestjs/common";
import { InjectRepository } from "@nestjs/typeorm";
import { DeepPartial, Repository, UpdateResult } from "typeorm";
import { Notification } from "src/modules/notifications/entities/notification.entity";
import { NotificationDelivery } from "@/modules/notifications/entities/notification-delivery.entity";
import { DeliveryAttempt } from "@/modules/notifications/entities/delivery-attempt.entity";

@Injectable()
export class NotificationRepository {
    constructor(
        @InjectRepository(Notification)
        private readonly notificationRepository: Repository<Notification>,

        @InjectRepository(NotificationDelivery)
        private readonly deliveryRepository: Repository<NotificationDelivery>,

        @InjectRepository(DeliveryAttempt)
        private readonly attemptRepository: Repository<DeliveryAttempt>,
    ) {}

    async create(
        data: DeepPartial<Notification>,
    ): Promise<Notification> {
        const notification = this.notificationRepository.create(data);

        return await this.notificationRepository.save(notification);
    }

    async createNotificationDelivery(
        data: DeepPartial<NotificationDelivery>,
    ): Promise<NotificationDelivery> {
        const notificationDelivery = this.deliveryRepository.create(data);

        return await this.deliveryRepository.save(notificationDelivery);
    }

    async updateNotificationDelivery(
        deliveryId: number,
        data: Partial<Pick<NotificationDelivery, "status" | "sent_at">>,
    ): Promise<UpdateResult> {
        return this.deliveryRepository.update(deliveryId, data);
    }

    async createAttempt(
        data: DeepPartial<DeliveryAttempt>,
    ): Promise<DeliveryAttempt> {
        const deliveryAttempt = this.attemptRepository.create(data);

        return await this.attemptRepository.save(deliveryAttempt);
    }

    
}
