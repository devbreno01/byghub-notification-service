import { MigrationInterface, QueryRunner } from 'typeorm';

export class NotificationEventId1798200000000 implements MigrationInterface {
  async up(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(
      'ALTER TABLE "notifications"."notifications" ADD COLUMN "event_id" uuid UNIQUE',
    );
  }

  async down(queryRunner: QueryRunner): Promise<void> {
    await queryRunner.query(
      'ALTER TABLE "notifications"."notifications" DROP COLUMN "event_id"',
    );
  }
}
