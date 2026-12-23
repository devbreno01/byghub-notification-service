import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  ManyToOne,
  JoinColumn,
  CreateDateColumn,
  Unique,
  type Relation,
} from 'typeorm';
import { NotificationDelivery } from './notification-delivery.entity';

export enum AttemptStatus {
  SUCCESS = 'SUCCESS',
  FAILED = 'FAILED',
}

@Entity('delivery_attempts')
@Unique(['delivery_id', 'attempt_number'])
export class DeliveryAttempt {
  @PrimaryGeneratedColumn()
  id!: number;

  @Column({ type: 'int', nullable: false })
  delivery_id!: number;

  @ManyToOne(
    () => NotificationDelivery,
    (delivery) => delivery.attempts,
    { nullable: false, onDelete: 'CASCADE' },
  )
  @JoinColumn({ name: 'delivery_id' })
  delivery!: Relation<NotificationDelivery>;

  @Column()
  attempt_number!: number;

  @Column({
    type: 'enum',
    enum: AttemptStatus,
  })
  status!: AttemptStatus;

  @Column({ type: 'text', nullable: true })
  error_message!: string | null;

  @Column({ type: 'varchar', length: 255, nullable: true })
  provider_message_id!: string | null;

  @CreateDateColumn()
  created_at!: Date;
}