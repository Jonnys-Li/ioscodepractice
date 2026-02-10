//
//  LBWTabBarButton.m
//  BuDeJie
//
//  Created by zjs on 2026/2/5.
//
#import "LBWTabBarButton.h"
#pragma mark - LBWTabBarButton



@implementation LBWTabBarButton

- (void)setSelected:(BOOL)selected {
    [super setSelected:selected];
    if (self.isPublishButton) {
        return;
    }
    [self setImage:selected ? self.selectedImage : self.normalImage forState:UIControlStateNormal];
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    // 确保文字属性不被重置（防止刷新后被覆盖）
    if (!self.isPublishButton && self.titleLabel) {
        self.titleLabel.font = [UIFont systemFontOfSize:16.0];
        self.titleLabel.textAlignment = NSTextAlignmentCenter;
    }
    
    if (self.isPublishButton) {
        [self layoutPublishButton];
    } else {
        [self layoutNormalButton];
    }
}

- (void)layoutPublishButton {
    // 发布按钮：图片居中，向上偏移
    CGRect imageFrame = self.imageView.frame;
    CGFloat imageSize = imageFrame.size.width;
    CGFloat buttonHeight = self.bounds.size.height;
    
    imageFrame.origin.x = (self.bounds.size.width - imageSize) / 2.0;
    imageFrame.origin.y = (buttonHeight - imageSize) / 2.0 + 5;
    self.imageView.frame = imageFrame;
}

- (void)layoutNormalButton {
    // 普通按钮：文字在图片正下方
    CGRect imageFrame = self.imageView.frame;
    CGRect titleFrame = self.titleLabel.frame;
    
    CGFloat buttonWidth = self.bounds.size.width;
    CGFloat buttonHeight = self.bounds.size.height;
    CGFloat imageSizeH = imageFrame.size.height;
    CGFloat imageSizeW=imageFrame.size.width;
    CGFloat titleHeight = titleFrame.size.height;
    CGFloat spacing = 5.0;
    
    // 计算图片位置（水平居中，垂直靠上）
    CGFloat imageY = (buttonHeight - imageSizeH - titleHeight - spacing) / 2.0;
    imageFrame.origin.x = (buttonWidth - imageSizeW) / 2.0;
    imageFrame.origin.y = imageY + 10;
    self.imageView.frame = imageFrame;
    
    // 计算文字位置（水平居中，在图片正下方）
    CGFloat titleY = imageY + imageSizeH + spacing;
    titleFrame.origin.x = (buttonWidth - titleFrame.size.width) / 2.0;
    titleFrame.origin.y = titleY + 5;
    self.titleLabel.frame = titleFrame;
}

@end
