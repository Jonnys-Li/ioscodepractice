//
//  LBWModel.h
//  TableViewAllUNeed
//
//  Created by zjs on 2026/1/28.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
//枚举出CellType种类
typedef NS_ENUM(NSInteger ,CellType)
{
    CellTypeText,
    CellTypeImage,
    CellTypeLong
};

@interface LBWModel : NSObject
@property(nonatomic,copy)NSString *title;
@property(nonatomic,copy)NSString *content;
@property(nonatomic,copy)NSString *imgURL;
@property(nonatomic,assign)CellType celltype;
+(instancetype)modelWithTitle:(NSString *)title content:(NSString *)content  imgURL:(NSString *)imgURL celltype:(CellType)celltype;
@end

NS_ASSUME_NONNULL_END
