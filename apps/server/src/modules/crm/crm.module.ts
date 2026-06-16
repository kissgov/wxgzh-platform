// CRM module — Sprint 0 skeleton
// Sprint 1 will add: 8 段 RFM 计算, FollowerScore service, scheduler 02:00 cron,
// FollowerSegmentRule CRUD, auto-tag integration with V1 FollowerTag
import { Module } from '@nestjs/common';
import { CrmController } from './crm.controller';

@Module({
  controllers: [CrmController],
  providers: [],
  exports: [],
})
export class CrmModule {}