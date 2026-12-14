import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { Secret, SecretMatch, SecretListMatch, SecretUpdateData, SecretRemoveMatch } from '../InstaboxTypes';
declare class SecretEntity extends InstaboxEntityBase<Secret, SecretMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: SecretEntity): SecretEntity;
    list(this: any, reqmatch?: SecretListMatch, ctrl?: Control): Promise<SecretEntity[]>;
    update(this: any, reqdata?: SecretUpdateData, ctrl?: Control): Promise<SecretEntity>;
    remove(this: any, reqmatch?: SecretRemoveMatch, ctrl?: Control): Promise<SecretEntity>;
}
export { SecretEntity };
