import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { Me, MeMatch, MeLoadMatch } from '../InstaboxTypes';
declare class MeEntity extends InstaboxEntityBase<Me, MeMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: MeEntity): MeEntity;
    load(this: any, reqmatch?: MeLoadMatch, ctrl?: Control): Promise<MeEntity>;
}
export { MeEntity };
