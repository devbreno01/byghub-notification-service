import { Processor, WorkerHost } from "@nestjs/bullmq"; 
import { Job } from "bullmq";
import { NotificationService } from "src/modules/notifications/notifications.service";

@Processor('notifications')
export class NotificationProcessor extends WorkerHost{
    constructor(private readonly service: NotificationService){
        super();
    }

    async process(job: Job): Promise<void>{
        console.log('WORKER IS RUNNING')
        console.log('Job ID:', job.id);
        console.log('Job name:', job.name);
        console.log('Job data:', job.data);
        // this.service.a
    }
}