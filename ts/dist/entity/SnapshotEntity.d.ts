import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { Snapshot, SnapshotMatch, SnapshotLoadMatch, SnapshotListMatch, SnapshotCreateData, SnapshotRemoveMatch } from '../InstaboxTypes';
declare class SnapshotEntity extends InstaboxEntityBase<Snapshot, SnapshotMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: SnapshotEntity): SnapshotEntity;
    load(this: any, reqmatch?: SnapshotLoadMatch, ctrl?: Control): Promise<SnapshotEntity>;
    list(this: any, reqmatch?: SnapshotListMatch, ctrl?: Control): Promise<SnapshotEntity[]>;
    create(this: any, reqdata?: SnapshotCreateData, ctrl?: Control): Promise<SnapshotEntity>;
    remove(this: any, reqmatch?: SnapshotRemoveMatch, ctrl?: Control): Promise<SnapshotEntity>;
}
export { SnapshotEntity };
