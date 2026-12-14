import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { File, FileMatch, FileLoadMatch, FileListMatch, FileUpdateData } from '../InstaboxTypes';
declare class FileEntity extends InstaboxEntityBase<File, FileMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: FileEntity): FileEntity;
    load(this: any, reqmatch?: FileLoadMatch, ctrl?: Control): Promise<FileEntity>;
    list(this: any, reqmatch?: FileListMatch, ctrl?: Control): Promise<FileEntity[]>;
    update(this: any, reqdata?: FileUpdateData, ctrl?: Control): Promise<FileEntity>;
}
export { FileEntity };
