import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { Port, PortMatch, PortListMatch, PortCreateData, PortRemoveMatch } from '../InstaboxTypes';
declare class PortEntity extends InstaboxEntityBase<Port, PortMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: PortEntity): PortEntity;
    list(this: any, reqmatch?: PortListMatch, ctrl?: Control): Promise<PortEntity[]>;
    create(this: any, reqdata?: PortCreateData, ctrl?: Control): Promise<PortEntity>;
    remove(this: any, reqmatch?: PortRemoveMatch, ctrl?: Control): Promise<PortEntity>;
}
export { PortEntity };
