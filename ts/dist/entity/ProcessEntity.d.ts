import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { Process, ProcessMatch, ProcessListMatch } from '../InstaboxTypes';
declare class ProcessEntity extends InstaboxEntityBase<Process, ProcessMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: ProcessEntity): ProcessEntity;
    list(this: any, reqmatch?: ProcessListMatch, ctrl?: Control): Promise<ProcessEntity[]>;
}
export { ProcessEntity };
