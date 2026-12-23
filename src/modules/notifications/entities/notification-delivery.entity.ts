import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  ManyToOne,
  OneToMany,
  JoinColumn,
  CreateDateColumn,
  UpdateDateColumn,
  Unique,
  type Relation,
} from 'typeorm';
import { Notification } from './notification.entity';
import { DeliveryAttempt } from './delivery-attempt.entity';
import { NotificationChannel } from '../enums/notification-channel.enum';
import { DeliveryStatus } from '../enums/delivery-status.enum';

@Entity('notification_deliveries')
@Unique(['notification_id', 'channel'])
export class NotificationDelivery {
  @PrimaryGeneratedColumn()
  id!: number;

  @Column({ type: 'int', nullable: true })
  notification_id!: number;

  @ManyToOne(
    () => Notification,
    (notification) => notification.deliveries,
    { nullable: false, onDelete: 'CASCADE' },
  )
  @JoinColumn({ name: 'notification_id' })
  notification!: Relation<Notification>;

  @Column({
    type: 'enum',
    enum: NotificationChannel,
  })
  channel!: NotificationChannel;

  @Column({
    type: 'enum',
    enum: DeliveryStatus,
    default: DeliveryStatus.PENDING,
  })
  status!: DeliveryStatus;

  @Column({ type: 'timestamptz', nullable: true })
  sent_at!: Date | null;

  @OneToMany(
    () => DeliveryAttempt,
    (attempt) => attempt.delivery,
  )
  attempts!: Relation<DeliveryAttempt[]>;

  @CreateDateColumn()
  created_at!: Date;

  @UpdateDateColumn()
  updated_at!: Date;
}