import { Injectable } from "@nestjs/common";
import { InjectRepository } from "@nestjs/typeorm";
import { DeepPartial, Repository } from "typeorm";
import { Notification } from "src/modules/notifications/entities/notification.entity";

@Injectable()
export class NotificationRepository {
    constructor(
        @InjectRepository(Notification)
        private readonly repository: Repository<Notification>,
    ) {}

    async create(
        data: DeepPartial<Notification>,
    ): Promise<Notification> {
        const notification = this.repository.create(data);

        return await this.repository.save(notification);
    }
}