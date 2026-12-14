import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { App, AppMatch, AppLoadMatch } from '../InstaboxTypes';
declare class AppEntity extends InstaboxEntityBase<App, AppMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: AppEntity): AppEntity;
    load(this: any, reqmatch?: AppLoadMatch, ctrl?: Control): Promise<AppEntity>;
}
export { AppEntity };
