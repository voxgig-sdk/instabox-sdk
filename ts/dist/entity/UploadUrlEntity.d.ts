import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { UploadUrl, UploadUrlMatch, UploadUrlCreateData } from '../InstaboxTypes';
declare class UploadUrlEntity extends InstaboxEntityBase<UploadUrl, UploadUrlMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: UploadUrlEntity): UploadUrlEntity;
    create(this: any, reqdata?: UploadUrlCreateData, ctrl?: Control): Promise<UploadUrlEntity>;
}
export { UploadUrlEntity };
