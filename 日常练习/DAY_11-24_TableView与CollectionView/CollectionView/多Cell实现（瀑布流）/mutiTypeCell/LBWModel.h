//
//  LBWModel.h
//  mutiTypeCell
//
//  Created by zjs on 2026/2/2.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
typedef NS_ENUM(NSInteger,LBWCellTYpe)
{
    LBWCellTYpeTxt=0,
    LBWCellTYpeImg=1,
    LBWCellTYpeMix=2
};

@interface LBWModel : NSObject
@property(nonatomic,assign)LBWCellTYpe type;
@property(nonatomic,copy)NSString *tittle;
@property(nonatomic,copy)NSString *subTitle;
@property(nonatomic,copy)NSString *imgURL;
+(instancetype)ModelWithType:(LBWCellTYpe)type Title:(NSString*)title SubTitle:(NSString*)subTitle ImgURL:(NSString*)imgURL;
@end

NS_ASSUME_NONNULL_END
