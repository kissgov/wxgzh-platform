// CrmController placeholder — Sprint 0 skeleton
// Sprint 1 will add real endpoints (recompute / scores / distribution / segments CRUD)
import { Test, TestingModule } from '@nestjs/testing';
import { CrmController } from './crm.controller';

describe('CrmController (Sprint 0 skeleton)', () => {
  let controller: CrmController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [CrmController],
    }).compile();
    controller = module.get<CrmController>(CrmController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });

  it('placeholder() should return Sprint 0 sentinel', () => {
    expect(controller.placeholder()).toEqual({
      status: 'sprint-0-skeleton',
      message: 'CRM endpoints ship in Sprint 1',
    });
  });
});