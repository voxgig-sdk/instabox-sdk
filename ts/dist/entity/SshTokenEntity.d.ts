import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { SshToken, SshTokenMatch, SshTokenListMatch, SshTokenCreateData, SshTokenRemoveMatch } from '../InstaboxTypes';
declare class SshTokenEntity extends InstaboxEntityBase<SshToken, SshTokenMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: SshTokenEntity): SshTokenEntity;
    list(this: any, reqmatch?: SshTokenListMatch, ctrl?: Control): Promise<SshTokenEntity[]>;
    create(this: any, reqdata?: SshTokenCreateData, ctrl?: Control): Promise<SshTokenEntity>;
    remove(this: any, reqmatch?: SshTokenRemoveMatch, ctrl?: Control): Promise<SshTokenEntity>;
}
export { SshTokenEntity };
