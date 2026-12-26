import 'dotenv/config';
import 'reflect-metadata';
import { DeliveryAttempt } from '@/modules/notifications/entities/delivery-attempt.entity';
import { Notification } from '@/modules/notifications/entities/notification.entity';
import { NotificationDelivery } from '@/modules/notifications/entities/notification-delivery.entity';
import { DataSource } from 'typeorm';

export default new DataSource({
  type: 'postgres',

  host: process.env.DB_HOST,
  port: Number(process.env.DB_PORT),
  username: process.env.DB_USERNAME,
  password: process.env.DB_PASSWORD,
  database: process.env.DB_DATABASE,

  schema: 'notifications',

  synchronize: false,

  entities: [
      Notification,
      NotificationDelivery,
      DeliveryAttempt
  ],

  migrations: [
    __dirname + '/migrations/*{.ts,.js}',
  ],

  migrationsTableName: 'typeorm_migrations',
});