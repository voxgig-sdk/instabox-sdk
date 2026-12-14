import { InstaboxEntityBase } from '../InstaboxEntityBase';
import type { InstaboxSDK } from '../InstaboxSDK';
import type { Control } from '../types';
import type { Delivery, DeliveryMatch, DeliveryListMatch, DeliveryUpdateData } from '../InstaboxTypes';
declare class DeliveryEntity extends InstaboxEntityBase<Delivery, DeliveryMatch> {
    constructor(client: InstaboxSDK, entopts: any);
    make(this: DeliveryEntity): DeliveryEntity;
    list(this: any, reqmatch?: DeliveryListMatch, ctrl?: Control): Promise<DeliveryEntity[]>;
    update(this: any, reqdata?: DeliveryUpdateData, ctrl?: Control): Promise<DeliveryEntity>;
}
export { DeliveryEntity };
