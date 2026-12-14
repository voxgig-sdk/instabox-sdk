import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { MacQueue, MacQueueMatch, MacQueueRemoveMatch } from '../InstaboxTypes';
declare class MacQueueEntity extends InstaboxEntityBase<MacQueue, MacQueueMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: MacQueueEntity): MacQueueEntity;
    remove(this: any, reqmatch?: MacQueueRemoveMatch, ctrl?: Control): Promise<MacQueueEntity>;
}
export { MacQueueEntity };
