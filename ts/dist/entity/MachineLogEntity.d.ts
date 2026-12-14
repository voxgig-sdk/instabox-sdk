import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { MachineLog, MachineLogMatch, MachineLogLoadMatch } from '../InstaboxTypes';
declare class MachineLogEntity extends InstaboxEntityBase<MachineLog, MachineLogMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: MachineLogEntity): MachineLogEntity;
    load(this: any, reqmatch?: MachineLogLoadMatch, ctrl?: Control): Promise<MachineLogEntity>;
}
export { MachineLogEntity };
