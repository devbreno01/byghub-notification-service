import { Processor, WorkerHost } from "@nestjs/bullmq"; 
import { Job } from "bullmq";

@Processor('notifications')
export class NotificationProcessor extends WorkerHost{
    async process(job: Job): Promise<void>{
        console.log('WORKER IS RUNNING')
        console.log('Job ID:', job.id);
        console.log('Job name:', job.name);
        console.log('Job data:', job.data);
    }
}