//
//  DataModel.h
//  UIDemo
//
//  Created by zjs on 2026/1/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger,CellType){
    CellTypeText,
    CellTypeImage,
    CellTypeVideo
};

@interface DataModel : NSObject
@property(nonatomic,assign) CellType cellType;
@property(nonatomic ,copy) NSString *title;
@property(nonatomic,copy) NSString *content;
@property (nonatomic,copy) NSString *imageURL;
@property (nonatomic,assign)CGFloat cellHeight;
+(instancetype)modelWithTitle:(NSString *)title content:(NSString *)content;
@end

NS_ASSUME_NONNULL_END
