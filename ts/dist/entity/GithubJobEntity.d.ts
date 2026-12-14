import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { GithubJob, GithubJobMatch, GithubJobLoadMatch, GithubJobListMatch } from '../InstaboxTypes';
declare class GithubJobEntity extends InstaboxEntityBase<GithubJob, GithubJobMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: GithubJobEntity): GithubJobEntity;
    load(this: any, reqmatch?: GithubJobLoadMatch, ctrl?: Control): Promise<GithubJobEntity>;
    list(this: any, reqmatch?: GithubJobListMatch, ctrl?: Control): Promise<GithubJobEntity[]>;
}
export { GithubJobEntity };
