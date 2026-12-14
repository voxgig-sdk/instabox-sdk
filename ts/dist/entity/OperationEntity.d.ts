import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { OperationType, OperationMatch, OperationLoadMatch } from '../InstaboxTypes';
declare class OperationEntity extends InstaboxEntityBase<OperationType, OperationMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: OperationEntity): OperationEntity;
    load(this: any, reqmatch?: OperationLoadMatch, ctrl?: Control): Promise<OperationEntity>;
}
export { OperationEntity };
