import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { GithubJobStat, GithubJobStatMatch, GithubJobStatLoadMatch } from '../InstaboxTypes';
declare class GithubJobStatEntity extends InstaboxEntityBase<GithubJobStat, GithubJobStatMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: GithubJobStatEntity): GithubJobStatEntity;
    load(this: any, reqmatch?: GithubJobStatLoadMatch, ctrl?: Control): Promise<GithubJobStatEntity>;
}
export { GithubJobStatEntity };
