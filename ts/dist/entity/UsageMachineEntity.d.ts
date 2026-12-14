import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { UsageMachine, UsageMachineMatch, UsageMachineListMatch } from '../InstaboxTypes';
declare class UsageMachineEntity extends InstaboxEntityBase<UsageMachine, UsageMachineMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: UsageMachineEntity): UsageMachineEntity;
    list(this: any, reqmatch?: UsageMachineListMatch, ctrl?: Control): Promise<UsageMachineEntity[]>;
}
export { UsageMachineEntity };
