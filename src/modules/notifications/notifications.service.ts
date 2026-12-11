import { Injectable } from "@nestjs/common";
import { Notification } from "src/modules/notifications/entities/notification.entity";
import { Repository } from "typeorm";

@Injectable()
export class NotificationService {
    constructor(
        private readonly repository: Repository<Notification>,
    ){}

    async create (data: Partial<Notification>){
        const notification = this.repository.create(data);
        return await this.repository.save(notification)
        
    }
}