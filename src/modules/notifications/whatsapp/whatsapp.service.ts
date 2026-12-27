import { Injectable } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';

@Injectable()
export class WhatsAppService {
  constructor(private readonly config: ConfigService) {}

  async sendMessage(to: string, text: string): Promise<string> {
    const digits = to?.replace(/[ ()+-]/g, '') ?? '';
    // const number =
    //   !to?.trim().startsWith('+') && /^\d{10,11}$/.test(digits)
    //     ? '55' + digits
    //     : digits;
    // if (!/^[1-9]\d{9,14}$/.test(number))
    //   throw new Error('Número de WhatsApp inválido');

    const number = to; 

    const key = this.config.getOrThrow<string>('EVOLUTION_API_KEY');
    const apiUrl = this.config.get<string>(
      'EVOLUTION_API_URL',
      'http://localhost:8080',
    );
    const instance = this.config.getOrThrow<string>('EVOLUTION_INSTANCE');
    const response = await fetch(
      `${apiUrl.replace(/\/$/, '')}/message/sendText/${encodeURIComponent(instance)}`,
      {
        method: 'POST',
        headers: { 'Content-Type': 'application/json', apikey: key },
        body: JSON.stringify({ number, text }),
        signal: AbortSignal.timeout(15000),
      },
    );
    if (!response.ok) throw new Error(`Evolution API HTTP ${response.status}`);
    const result = (await response.json()) as {
      key?: { id?: string };
      status?: string;
    };
    if (!result.key?.id || result.status === 'ERROR')
      throw new Error('Envio não confirmado pela Evolution API');
    return result.key.id;
  }
}
