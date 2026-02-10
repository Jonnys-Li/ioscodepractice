//
//  MomentModel.m
//  TableViewPure
//
//  Created by zjs on 2026/1/29.
//

#import "MomentModel.h"

@implementation MomentModel
-(MomentType)determinType{
    switch (self.imageUrls.count) {
        case 0:
            return MomentTypeText;
        case 1:
            return MomentTypeSingleImage;
        default:
            return MomentTypeMutipleImage;  // 2张及以上都是多图
    }
}
@end
