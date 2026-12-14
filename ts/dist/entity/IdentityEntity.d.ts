import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { Identity, IdentityMatch, IdentityListMatch, IdentityUpdateData, IdentityRemoveMatch } from '../InstaboxTypes';
declare class IdentityEntity extends InstaboxEntityBase<Identity, IdentityMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: IdentityEntity): IdentityEntity;
    list(this: any, reqmatch?: IdentityListMatch, ctrl?: Control): Promise<IdentityEntity[]>;
    update(this: any, reqdata?: IdentityUpdateData, ctrl?: Control): Promise<IdentityEntity>;
    remove(this: any, reqmatch?: IdentityRemoveMatch, ctrl?: Control): Promise<IdentityEntity>;
}
export { IdentityEntity };
