import { Injectable } from "@nestjs/common";
import { NotificationRepository } from "src/modules/notifications/repositories/notification.repository";
import { DeepPartial } from "typeorm";
import { Notification } from "src/modules/notifications/entities/notification.entity";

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

    // async register (data: PostCreatedEvent){
    //    return  this.repository.create({
    //         postId
    //    });
    // }
    
}