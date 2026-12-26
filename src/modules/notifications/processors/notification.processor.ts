import { NotificationChannel } from "@/modules/notifications/enums/notification-channel.enum";
import { Processor, WorkerHost } from "@nestjs/bullmq"; 
import { Job } from "bullmq";
import { NotificationService } from "src/modules/notifications/notifications.service";

@Processor('notifications')
export class NotificationProcessor extends WorkerHost{
    constructor(private readonly service: NotificationService){
        super();
    }

    async process(job: Job): Promise<void>{
        const notitifcation = await this.service.registerNotification(job.data);
        //whats 
        const notificationDelivery = await this.service.registerNotificationDelivery(notitifcation.id, job.data.userId, NotificationChannel.WHATSAPP);
        //code 
        //update 

        

    }
}