import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { Template, TemplateMatch, TemplateListMatch } from '../InstaboxTypes';
declare class TemplateEntity extends InstaboxEntityBase<Template, TemplateMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: TemplateEntity): TemplateEntity;
    list(this: any, reqmatch?: TemplateListMatch, ctrl?: Control): Promise<TemplateEntity[]>;
}
export { TemplateEntity };
