//
//  LBWModel.h
//  UItableViewCellIDetail
//
//  Created by zjs on 2026/2/2.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

// Cell 类型枚举
typedef NS_ENUM(NSInteger, LBWCellType) {
    LBWCellTypeDefault = 0,  // 默认类型（原有样式）
    LBWCellTypeImageLeft,    // 图片在左侧的类型
    LBWCellTypeNoImage       // 无图片类型
};

@interface LBWModel : NSObject
@property(nonatomic,copy)NSString *title;
@property(nonatomic,copy)NSString *subTitle;
@property (nonatomic,copy)NSString *imgURL;
@property(nonatomic,assign)LBWCellType cellType; // Cell 类型
+(instancetype)ModelWithTitle:(NSString*)title SubTitle:(NSString*)subTitle ImgURL:(NSString*)imgURL;
+(instancetype)ModelWithTitle:(NSString*)title SubTitle:(NSString*)subTitle ImgURL:(NSString*)imgURL CellType:(LBWCellType)cellType;
@end

NS_ASSUME_NONNULL_END
