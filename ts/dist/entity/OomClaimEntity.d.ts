import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { OomClaim, OomClaimMatch, OomClaimCreateData } from '../InstaboxTypes';
declare class OomClaimEntity extends InstaboxEntityBase<OomClaim, OomClaimMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: OomClaimEntity): OomClaimEntity;
    create(this: any, reqdata?: OomClaimCreateData, ctrl?: Control): Promise<OomClaimEntity>;
}
export { OomClaimEntity };
