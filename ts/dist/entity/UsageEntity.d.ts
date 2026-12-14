import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { Usage, UsageMatch, UsageLoadMatch } from '../InstaboxTypes';
declare class UsageEntity extends InstaboxEntityBase<Usage, UsageMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: UsageEntity): UsageEntity;
    load(this: any, reqmatch?: UsageLoadMatch, ctrl?: Control): Promise<UsageEntity>;
}
export { UsageEntity };
