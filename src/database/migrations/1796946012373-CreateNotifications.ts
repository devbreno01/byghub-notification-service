import { MigrationInterface, QueryRunner } from "typeorm";

export class CreateNotifications1796946012373 implements MigrationInterface {
    name = 'CreateNotifications1796946012373'

    public async up(queryRunner: QueryRunner): Promise<void> {
        await queryRunner.query(`CREATE TABLE "notifications"."notifications" ("id" SERIAL NOT NULL, "agency_id" bigint NOT NULL, "client_id" bigint, "user_id" bigint, "event_id" uuid NOT NULL, "event_type" character varying(100) NOT NULL, "channel" character varying(30) NOT NULL, "recipient" character varying(255), "status" character varying(30) NOT NULL DEFAULT 'PENDING', "send_at" TIMESTAMP WITH TIME ZONE, "created_at" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(), "updated_at" TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(), CONSTRAINT "PK_6a72c3c0f683f6462415e653c3a" PRIMARY KEY ("id"))`);
        await queryRunner.query(`CREATE INDEX "idx_notifications_agency_created" ON "notifications"."notifications"  ("agency_id", "created_at") `);
    }

    public async down(queryRunner: QueryRunner): Promise<void> {
        await queryRunner.query(`DROP INDEX "notifications"."idx_notifications_agency_created"`);
        await queryRunner.query(`DROP TABLE "notifications"."notifications"`);
    }

}
