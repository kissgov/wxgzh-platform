// AIGC module — Sprint 0 skeleton
// Sprint 1 will add: LLM provider routing 扩展, OssService 注入, BullMQ producer, AigcUsageMeter
import { Module } from '@nestjs/common';
import { AigcController } from './aigc.controller';

@Module({
  controllers: [AigcController],
  providers: [],
  exports: [],
})
export class AigcModule {}