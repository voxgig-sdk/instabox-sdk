import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { ExecHistoryEntry, ExecHistoryEntryMatch, ExecHistoryEntryLoadMatch, ExecHistoryEntryListMatch } from '../InstaboxTypes';
declare class ExecHistoryEntryEntity extends InstaboxEntityBase<ExecHistoryEntry, ExecHistoryEntryMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: ExecHistoryEntryEntity): ExecHistoryEntryEntity;
    load(this: any, reqmatch?: ExecHistoryEntryLoadMatch, ctrl?: Control): Promise<ExecHistoryEntryEntity>;
    list(this: any, reqmatch?: ExecHistoryEntryListMatch, ctrl?: Control): Promise<ExecHistoryEntryEntity[]>;
}
export { ExecHistoryEntryEntity };
