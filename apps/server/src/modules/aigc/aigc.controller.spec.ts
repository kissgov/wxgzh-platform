// AigcController placeholder — Sprint 0 skeleton
// Sprint 1 will add real endpoints (create / outline / body / publish-draft / usage)
import { Test, TestingModule } from '@nestjs/testing';
import { AigcController } from './aigc.controller';

describe('AigcController (Sprint 0 skeleton)', () => {
  let controller: AigcController;

  beforeEach(async () => {
    const module: TestingModule = await Test.createTestingModule({
      controllers: [AigcController],
    }).compile();
    controller = module.get<AigcController>(AigcController);
  });

  it('should be defined', () => {
    expect(controller).toBeDefined();
  });

  it('placeholder() should return Sprint 0 sentinel', () => {
    expect(controller.placeholder()).toEqual({
      status: 'sprint-0-skeleton',
      message: 'AIGC endpoints ship in Sprint 1',
    });
  });
});