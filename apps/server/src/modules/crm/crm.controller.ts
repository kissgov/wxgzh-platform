// CRM module controller — Sprint 0 placeholder
// 真实 endpoints 在 Sprint 1 (crm.service + 8 endpoint + scheduler 02:00 cron) 实现
// 详 spec: docs/superpowers/specs/2026-06-03-v2.1-kickoff-design.md §5.2
import { Controller, Get } from '@nestjs/common';

@Controller('crm')
export class CrmController {
  @Get('_sprint0')
  placeholder() {
    return {
      status: 'sprint-0-skeleton',
      message: 'CRM endpoints ship in Sprint 1',
    };
  }
}