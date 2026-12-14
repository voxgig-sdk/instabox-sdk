import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { MachineIdentity, MachineIdentityMatch, MachineIdentityLoadMatch, MachineIdentityUpdateData } from '../InstaboxTypes';
declare class MachineIdentityEntity extends InstaboxEntityBase<MachineIdentity, MachineIdentityMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: MachineIdentityEntity): MachineIdentityEntity;
    load(this: any, reqmatch?: MachineIdentityLoadMatch, ctrl?: Control): Promise<MachineIdentityEntity>;
    update(this: any, reqdata?: MachineIdentityUpdateData, ctrl?: Control): Promise<MachineIdentityEntity>;
}
export { MachineIdentityEntity };
