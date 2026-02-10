//
//  LBWModel.h
//  LBWTableView
//
//  Created by zjs on 2026/2/2.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
typedef NS_ENUM(NSInteger ,CellType)
{
    CellTypeTXT=0,
    CellTypeIMG=1,
    CellTypeMIX=2
};
@interface LBWModel : NSObject
@property(nonatomic,assign)CellType type;
@property(nonatomic,copy)NSString* title;
@property(nonatomic,copy)NSString *subTitle;
@property(nonatomic,copy)NSString *imgURL;
+(instancetype)ImageModelWithTitle:(NSString*)title SubTitle:(NSString*)subTitle ImageURL:(NSString*)imgURL CellType:(CellType)type;
@end

NS_ASSUME_NONNULL_END
