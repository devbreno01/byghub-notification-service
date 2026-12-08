import { Module } from '@nestjs/common';
import { BullModule } from '@nestjs/bullmq'; 
import { ConfigModule, ConfigService } from '@nestjs/config';
@Module({
  imports: [
    ConfigModule.forRoot({
      isGlobal: true,
      envFilePath: '.env',
    }),
    BullModule.forRootAsync({
      inject: [ConfigService],
      useFactory: (config: ConfigService) => ({
        connection:{
          host: config.getOrThrow<string>('REDIS_HOST'),
          port: config.getOrThrow<string>('REDIS_PORT')
        },
        prefix: 'byghub'
      })
    }),
  ],
  controllers: [],
  providers: [],
})
export class AppModule {}
