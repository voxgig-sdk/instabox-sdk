import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { FeedbackReport, FeedbackReportMatch, FeedbackReportCreateData } from '../InstaboxTypes';
declare class FeedbackReportEntity extends InstaboxEntityBase<FeedbackReport, FeedbackReportMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: FeedbackReportEntity): FeedbackReportEntity;
    create(this: any, reqdata?: FeedbackReportCreateData, ctrl?: Control): Promise<FeedbackReportEntity>;
}
export { FeedbackReportEntity };
