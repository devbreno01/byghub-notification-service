import {
    Entity,
    Column, 
    PrimaryGeneratedColumn,
    CreateDateColumn, 
    UpdateDateColumn,
    Index
} from 'typeorm';

import { NotificationStatus  } from 'src/modules/notifications/enums/notification-status.enum';
import { NotificationChannel } from 'src/modules/notifications/enums/notification-channel.enum';

@Entity({
    name: 'notifications',
    schema: 'notifications'
})
@Index('idx_notifications_agency_created', ['agencyId', 'createdAt'])
export class Notification {
    @PrimaryGeneratedColumn('increment')
    id!: number

    @Column({
        name:'agency_id',
        type: 'bigint'
    })
    agencyid!: number

    @Column({
        name:'client_id',
        type: 'bigint',
        nullable: true
    })
    clientId!: number

    @Column({
        name:'user_id',
        type: 'bigint',
        nullable: true
    })
    userId!: number

    @Column({
        name: 'event_id',
        type: 'uuid',
    })
    eventId!: string;

    @Column({
        name: 'event_type',
        type: 'varchar',
        length: 100,
    })
    eventType!: string;

    @Column({
        type: 'varchar',
        length: 30,
    })
    channel!: NotificationChannel;

    /**
     * para quem a notificação foi enviada, numero de wpp de destino ou email de destino
     * muito útil para ter maior contexto nos logs
     */
    @Column({
        type: 'varchar',
        length: 255,
        nullable: true,
    })
    recipient!: string | null;

    @Column({
        type: 'varchar',
        length: 30, 
        default: NotificationStatus.PENDING 
    })
    status!: string

    @Column({
        name: 'send_at',
        type: 'timestamptz',
        nullable: true
    })
    sendAt!: Date | null 

    @CreateDateColumn({
         name: 'created_at',
        type: 'timestamptz',
    })
    createdAt!: Date;

    @UpdateDateColumn({
        name: 'updated_at',
        type: 'timestamptz',
    })
    updatedAt!: Date;
}