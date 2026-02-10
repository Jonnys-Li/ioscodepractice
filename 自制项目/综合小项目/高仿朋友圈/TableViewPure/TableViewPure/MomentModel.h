//
//  MomentModel.h
//  TableViewPure
//
//  Created by zjs on 2026/1/29.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
//开头先写model
typedef NS_ENUM(NSInteger,MomentType)
{
    MomentTypeText =0,
    MomentTypeSingleImage =1,//单图
    MomentTypeMutipleImage =2 //多图
};
@interface MomentModel : NSObject
@property(nonatomic,copy) NSString *momentId;
@property (nonatomic ,copy) NSString *userName;
@property (nonatomic ,copy) NSString *avatarUrl;
@property (nonatomic ,copy)NSString *content;
@property (nonatomic,strong) NSArray<NSString*> *imageUrls;
@property(nonatomic,copy)NSString *timeString;
@property (nonatomic ,assign)MomentType type;
//根据内容判断cell类型
-(MomentType)determinType;
@end

NS_ASSUME_NONNULL_END
