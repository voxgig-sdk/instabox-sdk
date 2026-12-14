import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { MachineMetric, MachineMetricMatch, MachineMetricListMatch } from '../InstaboxTypes';
declare class MachineMetricEntity extends InstaboxEntityBase<MachineMetric, MachineMetricMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: MachineMetricEntity): MachineMetricEntity;
    list(this: any, reqmatch?: MachineMetricListMatch, ctrl?: Control): Promise<MachineMetricEntity[]>;
}
export { MachineMetricEntity };
