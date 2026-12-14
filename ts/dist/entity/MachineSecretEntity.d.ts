import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { MachineSecret, MachineSecretMatch, MachineSecretLoadMatch, MachineSecretCreateData, MachineSecretUpdateData } from '../InstaboxTypes';
declare class MachineSecretEntity extends InstaboxEntityBase<MachineSecret, MachineSecretMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: MachineSecretEntity): MachineSecretEntity;
    load(this: any, reqmatch?: MachineSecretLoadMatch, ctrl?: Control): Promise<MachineSecretEntity>;
    create(this: any, reqdata?: MachineSecretCreateData, ctrl?: Control): Promise<MachineSecretEntity>;
    update(this: any, reqdata?: MachineSecretUpdateData, ctrl?: Control): Promise<MachineSecretEntity>;
}
export { MachineSecretEntity };
