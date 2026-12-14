import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { SecretImport, SecretImportMatch, SecretImportCreateData } from '../InstaboxTypes';
declare class SecretImportEntity extends InstaboxEntityBase<SecretImport, SecretImportMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: SecretImportEntity): SecretImportEntity;
    create(this: any, reqdata?: SecretImportCreateData, ctrl?: Control): Promise<SecretImportEntity>;
}
export { SecretImportEntity };
