import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { AppTemplate, AppTemplateMatch, AppTemplateListMatch } from '../InstaboxTypes';
declare class AppTemplateEntity extends InstaboxEntityBase<AppTemplate, AppTemplateMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: AppTemplateEntity): AppTemplateEntity;
    list(this: any, reqmatch?: AppTemplateListMatch, ctrl?: Control): Promise<AppTemplateEntity[]>;
}
export { AppTemplateEntity };
