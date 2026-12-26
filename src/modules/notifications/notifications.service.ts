import { Injectable } from "@nestjs/common";
import { NotificationRepository } from "src/modules/notifications/repositories/notification.repository";
import { DeepPartial } from "typeorm";
import { Notification } from "src/modules/notifications/entities/notification.entity";
import { DeliveryStatus } from "@/modules/notifications/enums/delivery-status.enum";
import { NotificationChannel } from "@/modules/notifications/enums/notification-channel.enum";
import { AttemptStatus } from "@/modules/notifications/entities/delivery-attempt.entity";


type PostCreatedEvent = {
    postId: number, 
    title: string, 
    format: string, 
    scheduledDate: Date,
    url?: string, 
    eventId: string
    
}

@Injectable()
export class NotificationService {
    constructor(
        private readonly repository: NotificationRepository,
    ){}

    async registerNotification (data: PostCreatedEvent){
       return await this.repository.create({
            title: data.title,
            event_type: data.format,
            payload: {
                scheduledDate: data.scheduledDate,
                url: data.url,
                eventId: data.eventId
            }, 
            
       });
    }

    async registerNotificationDelivery(notificationId: number, userId: number, channel: NotificationChannel = NotificationChannel.WHATSAPP){
        return await this.repository.createNotificationDelivery({
            notification_id: notificationId,
            channel: channel,
            status:  DeliveryStatus.PENDING
        });
    }
    
    async updateNotificationDelivery(deliveryId: number, status: DeliveryStatus, sentAt?: Date){
        return await this.repository.updateNotificationDelivery(deliveryId, {
            status: status,
            sent_at: sentAt || null
        });
    }

    async registerDeliveryAttempt(deliveryId: number, status: AttemptStatus, errorMessage?: string){      
        return await this.repository.createAttempt({
            delivery_id: deliveryId,
            status: status,
            error_message: errorMessage || null
        });
    }
}