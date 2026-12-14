import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { ExportSource, ExportSourceMatch, ExportSourceListMatch } from '../InstaboxTypes';
declare class ExportSourceEntity extends InstaboxEntityBase<ExportSource, ExportSourceMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: ExportSourceEntity): ExportSourceEntity;
    list(this: any, reqmatch?: ExportSourceListMatch, ctrl?: Control): Promise<ExportSourceEntity[]>;
}
export { ExportSourceEntity };
