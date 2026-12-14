import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { InviteCode, InviteCodeMatch, InviteCodeLoadMatch, InviteCodeUpdateData } from '../InstaboxTypes';
declare class InviteCodeEntity extends InstaboxEntityBase<InviteCode, InviteCodeMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: InviteCodeEntity): InviteCodeEntity;
    load(this: any, reqmatch?: InviteCodeLoadMatch, ctrl?: Control): Promise<InviteCodeEntity>;
    update(this: any, reqdata?: InviteCodeUpdateData, ctrl?: Control): Promise<InviteCodeEntity>;
}
export { InviteCodeEntity };
