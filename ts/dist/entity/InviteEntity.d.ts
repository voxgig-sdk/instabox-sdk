import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { Invite, InviteMatch, InviteListMatch, InviteCreateData, InviteRemoveMatch } from '../InstaboxTypes';
declare class InviteEntity extends InstaboxEntityBase<Invite, InviteMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: InviteEntity): InviteEntity;
    list(this: any, reqmatch?: InviteListMatch, ctrl?: Control): Promise<InviteEntity[]>;
    create(this: any, reqdata?: InviteCreateData, ctrl?: Control): Promise<InviteEntity>;
    remove(this: any, reqmatch?: InviteRemoveMatch, ctrl?: Control): Promise<InviteEntity>;
}
export { InviteEntity };
