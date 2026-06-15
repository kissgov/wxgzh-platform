// AIGC module controller — Sprint 0 placeholder
// 真实 endpoints 在 Sprint 1 (aigc.service + 9 endpoint) 实现
// 详 spec: docs/superpowers/specs/2026-06-03-v2.1-kickoff-design.md §5.1
import { Controller, Get } from '@nestjs/common';

@Controller('aigc')
export class AigcController {
  @Get('_sprint0')
  placeholder() {
    return {
      status: 'sprint-0-skeleton',
      message: 'AIGC endpoints ship in Sprint 1',
    };
  }
}