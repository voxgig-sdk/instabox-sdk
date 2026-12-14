import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { Export, ExportMatch, ExportLoadMatch, ExportCreateData } from '../InstaboxTypes';
import { BinaryHandle as InstaboxBinaryHandle } from '../utility/codec/HandleCodec';
declare class ExportEntity extends InstaboxEntityBase<Export, ExportMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: ExportEntity): ExportEntity;
    binary(slot: "download"): InstaboxBinaryHandle<ExportEntity>;
    load(this: any, reqmatch?: ExportLoadMatch, ctrl?: Control): Promise<ExportEntity>;
    create(this: any, reqdata?: ExportCreateData, ctrl?: Control): Promise<ExportEntity>;
}
export { ExportEntity };
