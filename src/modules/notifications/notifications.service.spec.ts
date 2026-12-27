jest.mock('@nestjs/bullmq', () => ({
  WorkerHost: class {},
  Processor: () => () => undefined,
}));
jest.mock('@nestjs/config', () => ({
  ConfigService: class {
    constructor(private values: Record<string, string>) {}
    get(key: string) {
      return this.values[key];
    }
    getOrThrow(key: string) {
      return this.values[key];
    }
  },
}));
import { ConfigService } from '@nestjs/config';
import type { Job } from 'bullmq';
import { NotificationProcessor } from './processors/notification.processor';
import { NotificationService, type PostCreated } from './notifications.service';
import { NotificationRepository } from './repositories/notification.repository';
import { WhatsAppService } from './whatsapp/whatsapp.service';

describe('post.created WhatsApp', () => {
  const job = {
    name: 'post.created',
    opts: { attempts: 4 },
    attemptsMade: 0,
    data: {
      eventId: 'event',
      userId: 5,
      number: '(11) 99999-9999',
      title: 'Post',
    },
  } as Job<PostCreated>;
  const prepare = jest.fn();
  const finish = jest.fn();
  const config = new ConfigService({
    EVOLUTION_API_KEY: 'test',
    EVOLUTION_INSTANCE: 'demo',
    EVOLUTION_API_URL: 'http://example.test',
  });
  const processor = new NotificationProcessor(
    new NotificationService(
      { prepare, finish } as unknown as NotificationRepository,
      new WhatsAppService(config),
    ),
  );

  beforeEach(() => {
    jest.clearAllMocks();
    prepare.mockResolvedValue({ id: 2, status: 'PROCESSING' });
  });
  afterEach(() => {
    jest.restoreAllMocks();
  });

  it('submits a Brazilian number and saves the provider id', async () => {
    const send = jest
      .spyOn(global, 'fetch')
      .mockResolvedValue(Response.json({ key: { id: 'abc' } }));
    await processor.process(job);
    expect(send).toHaveBeenCalledWith(
      'http://example.test/message/sendText/demo',
      expect.objectContaining({
        body: JSON.stringify({
          number: '5511999999999',
          text: 'O post “Post” aguarda sua aprovação no BygHub.',
        }),
      }),
    );
    expect(finish).toHaveBeenCalledWith(
      2,
      expect.objectContaining({
        status: 'SUCCESS',
        provider_message_id: 'abc',
      }),
      'SENT',
    );
  });

  it('rethrows every failure and only marks the final one as terminal', async () => {
    jest
      .spyOn(global, 'fetch')
      .mockResolvedValue(new Response(null, { status: 503 }));
    for (let i = 0; i < 4; i++) {
      await expect(
        processor.process({ ...job, attemptsMade: i } as Job<PostCreated>),
      ).rejects.toThrow('HTTP 503');
      expect(finish).toHaveBeenNthCalledWith(
        i + 1,
        2,
        expect.objectContaining({
          status: 'FAILED',
          error_message: 'Evolution API HTTP 503',
        }),
        i === 3 ? 'FAILED' : 'PENDING',
      );
    }
  });

  it('skips a previously sent delivery', async () => {
    const send = jest.spyOn(global, 'fetch').mockRejectedValue(new Error());
    prepare.mockResolvedValue({ id: 2, status: 'SENT' });
    await processor.process(job);
    expect(send).not.toHaveBeenCalled();
    expect(finish).not.toHaveBeenCalled();
  });
});
