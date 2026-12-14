import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { MachineVault, MachineVaultMatch, MachineVaultLoadMatch, MachineVaultUpdateData } from '../InstaboxTypes';
declare class MachineVaultEntity extends InstaboxEntityBase<MachineVault, MachineVaultMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: MachineVaultEntity): MachineVaultEntity;
    load(this: any, reqmatch?: MachineVaultLoadMatch, ctrl?: Control): Promise<MachineVaultEntity>;
    update(this: any, reqdata?: MachineVaultUpdateData, ctrl?: Control): Promise<MachineVaultEntity>;
}
export { MachineVaultEntity };
