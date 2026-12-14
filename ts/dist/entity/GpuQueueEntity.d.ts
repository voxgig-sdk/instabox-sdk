import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { GpuQueue, GpuQueueMatch, GpuQueueListMatch, GpuQueueRemoveMatch } from '../InstaboxTypes';
declare class GpuQueueEntity extends InstaboxEntityBase<GpuQueue, GpuQueueMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: GpuQueueEntity): GpuQueueEntity;
    list(this: any, reqmatch?: GpuQueueListMatch, ctrl?: Control): Promise<GpuQueueEntity[]>;
    remove(this: any, reqmatch?: GpuQueueRemoveMatch, ctrl?: Control): Promise<GpuQueueEntity>;
}
export { GpuQueueEntity };
