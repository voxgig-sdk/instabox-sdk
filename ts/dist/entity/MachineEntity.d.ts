import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { Machine, MachineMatch, MachineLoadMatch, MachineListMatch, MachineCreateData, MachineUpdateData, MachineRemoveMatch } from '../InstaboxTypes';
declare class MachineEntity extends InstaboxEntityBase<Machine, MachineMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: MachineEntity): MachineEntity;
    load(this: any, reqmatch?: MachineLoadMatch, ctrl?: Control): Promise<MachineEntity>;
    list(this: any, reqmatch?: MachineListMatch, ctrl?: Control): Promise<MachineEntity[]>;
    create(this: any, reqdata?: MachineCreateData, ctrl?: Control): Promise<MachineEntity>;
    update(this: any, reqdata?: MachineUpdateData, ctrl?: Control): Promise<MachineEntity>;
    remove(this: any, reqmatch?: MachineRemoveMatch, ctrl?: Control): Promise<MachineEntity>;
}
export { MachineEntity };
