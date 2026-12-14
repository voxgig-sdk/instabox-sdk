import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { ActivityLease, ActivityLeaseMatch, ActivityLeaseUpdateData, ActivityLeaseRemoveMatch } from '../InstaboxTypes';
declare class ActivityLeaseEntity extends InstaboxEntityBase<ActivityLease, ActivityLeaseMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: ActivityLeaseEntity): ActivityLeaseEntity;
    update(this: any, reqdata?: ActivityLeaseUpdateData, ctrl?: Control): Promise<ActivityLeaseEntity>;
    remove(this: any, reqmatch?: ActivityLeaseRemoveMatch, ctrl?: Control): Promise<ActivityLeaseEntity>;
}
export { ActivityLeaseEntity };
