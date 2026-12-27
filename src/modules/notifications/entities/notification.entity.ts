import {
  Entity,
  PrimaryGeneratedColumn,
  Column,
  OneToMany,
  CreateDateColumn,
  UpdateDateColumn,
  type Relation,
} from 'typeorm';
import { NotificationDelivery } from './notification-delivery.entity';

@Entity('notifications')
export class Notification {
  @PrimaryGeneratedColumn()
  id!: number;

  @Column({ type: 'uuid', nullable: true, unique: true })
  event_id!: string | null;

  @Column({ type: 'int', nullable: true })
  agency_id!: number;

  @Column({ type: 'int', nullable: true })
  user_id!: number | null;

  @Column({ type: 'int', nullable: true })
  client_id!: number | null;

  @Column()
  title!: string;

  @Column('text')
  message!: string;

  @Column()
  event_type!: string;

  @Column({ type: 'jsonb', nullable: true })
  payload!: Record<string, unknown> | null;

  @OneToMany(() => NotificationDelivery, (delivery) => delivery.notification)
  deliveries!: Relation<NotificationDelivery[]>;

  @CreateDateColumn()
  created_at!: Date;

  @UpdateDateColumn()
  updated_at!: Date;
}
