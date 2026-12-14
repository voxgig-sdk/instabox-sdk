import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { Org, OrgMatch, OrgLoadMatch, OrgListMatch, OrgUpdateData } from '../InstaboxTypes';
declare class OrgEntity extends InstaboxEntityBase<Org, OrgMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: OrgEntity): OrgEntity;
    load(this: any, reqmatch?: OrgLoadMatch, ctrl?: Control): Promise<OrgEntity>;
    list(this: any, reqmatch?: OrgListMatch, ctrl?: Control): Promise<OrgEntity[]>;
    update(this: any, reqdata?: OrgUpdateData, ctrl?: Control): Promise<OrgEntity>;
}
export { OrgEntity };
