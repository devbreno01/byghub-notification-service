import { MigrationInterface, QueryRunner } from "typeorm";

export class CreateNotificationDeliveries1797992324983 implements MigrationInterface {
    name = 'CreateNotificationDeliveries1797992324983'

    public async up(queryRunner: QueryRunner): Promise<void> {
        await queryRunner.query(`DROP INDEX "notifications"."idx_notifications_agency_created"`);
        await queryRunner.query(`CREATE TYPE "notifications"."notification_deliveries_channel_enum" AS ENUM('EMAIL', 'WHATSAPP')`);
        await queryRunner.query(`CREATE TYPE "notifications"."notification_deliveries_status_enum" AS ENUM('PENDING', 'PROCESSING', 'SENT', 'FAILED')`);
        await queryRunner.query(`CREATE TABLE "notifications"."notification_deliveries" ("id" SERIAL NOT NULL, "notification_id" integer, "channel" "notifications"."notification_deliveries_channel_enum" NOT NULL, "status" "notifications"."notification_deliveries_status_enum" NOT NULL DEFAULT 'PENDING', "sent_at" TIMESTAMP WITH TIME ZONE, "created_at" TIMESTAMP NOT NULL DEFAULT now(), "updated_at" TIMESTAMP NOT NULL DEFAULT now(), CONSTRAINT "UQ_1e7ea14e7f96c20db155b8b970e" UNIQUE ("notification_id", "channel"), CONSTRAINT "PK_81daeff81f237bd384f7cfc4a4c" PRIMARY KEY ("id"))`);
        await queryRunner.query(`CREATE TYPE "notifications"."delivery_attempts_status_enum" AS ENUM('SUCCESS', 'FAILED')`);
        await queryRunner.query(`CREATE TABLE "notifications"."delivery_attempts" ("id" SERIAL NOT NULL, "delivery_id" integer NOT NULL, "attempt_number" integer NOT NULL, "status" "notifications"."delivery_attempts_status_enum" NOT NULL, "error_message" text, "provider_message_id" character varying(255), "created_at" TIMESTAMP NOT NULL DEFAULT now(), CONSTRAINT "UQ_4084d3cde31b14a10da92157afa" UNIQUE ("delivery_id", "attempt_number"), CONSTRAINT "PK_41eba4eb5401d72860f7cd9a7ac" PRIMARY KEY ("id"))`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "event_id"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "channel"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "recipient"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "status"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "send_at"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "title" character varying NOT NULL`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "message" text NOT NULL`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "payload" jsonb`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "agency_id"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "agency_id" integer`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "user_id"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "user_id" integer`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "client_id"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "client_id" integer`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "event_type"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "event_type" character varying NOT NULL`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "created_at"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "created_at" TIMESTAMP NOT NULL DEFAULT now()`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "updated_at"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "updated_at" TIMESTAMP NOT NULL DEFAULT now()`);
        await queryRunner.query(`ALTER TABLE "notifications"."notification_deliveries" ADD CONSTRAINT "FK_435486b970fffc3e33a7450ee97" FOREIGN KEY ("notification_id") REFERENCES "notifications"."notifications"("id") ON DELETE CASCADE ON UPDATE NO ACTION`);
        await queryRunner.query(`ALTER TABLE "notifications"."delivery_attempts" ADD CONSTRAINT "FK_a9d7e7212c87084249a641ab455" FOREIGN KEY ("delivery_id") REFERENCES "notifications"."notification_deliveries"("id") ON DELETE CASCADE ON UPDATE NO ACTION`);
    }

    public async down(queryRunner: QueryRunner): Promise<void> {
        await queryRunner.query(`ALTER TABLE "notifications"."delivery_attempts" DROP CONSTRAINT "FK_a9d7e7212c87084249a641ab455"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notification_deliveries" DROP CONSTRAINT "FK_435486b970fffc3e33a7450ee97"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "updated_at"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "updated_at" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "created_at"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "created_at" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now()`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "event_type"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "event_type" character varying(100) NOT NULL`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "client_id"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "client_id" bigint`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "user_id"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "user_id" bigint`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "agency_id"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "agency_id" bigint NOT NULL`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "payload"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "message"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" DROP COLUMN "title"`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "send_at" TIMESTAMP WITH TIME ZONE`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "status" character varying(30) NOT NULL DEFAULT 'PENDING'`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "recipient" character varying(255)`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "channel" character varying(30) NOT NULL`);
        await queryRunner.query(`ALTER TABLE "notifications"."notifications" ADD "event_id" uuid NOT NULL`);
        await queryRunner.query(`DROP TABLE "notifications"."delivery_attempts"`);
        await queryRunner.query(`DROP TYPE "notifications"."delivery_attempts_status_enum"`);
        await queryRunner.query(`DROP TABLE "notifications"."notification_deliveries"`);
        await queryRunner.query(`DROP TYPE "notifications"."notification_deliveries_status_enum"`);
        await queryRunner.query(`DROP TYPE "notifications"."notification_deliveries_channel_enum"`);
        await queryRunner.query(`CREATE INDEX "idx_notifications_agency_created" ON "notifications"."notifications" USING btree ("agency_id", "created_at") `);
    }

}
