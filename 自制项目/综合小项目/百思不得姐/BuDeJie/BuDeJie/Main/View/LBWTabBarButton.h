//
//  LBWTabBarButton.h
//  BuDeJie
//
//  Created by zjs on 2026/2/5.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface LBWTabBarButton : UIButton

@property (nonatomic, strong) UIImage *normalImage;
@property (nonatomic, strong) UIImage *selectedImage;
@property (nonatomic, assign) BOOL isPublishButton;

@end

NS_ASSUME_NONNULL_END
