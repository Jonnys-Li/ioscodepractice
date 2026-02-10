//
//  GTNewsLargeImageCell.m
//  NewsDayly
//
//  Created by zjs on 2026/1/14.
//

#import "GTNewsLargeImageCell.h"
#import "GTNewsTableViewCell.h"
#import <Masonry/Masonry.h>

@implementation GTNewsLargeImageCell

-(void)setupSubViews{
    [super setupSubViews];
    // 重新设置大图布局（图片在上方）
    [self.thumbnailView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView).offset(10);
        make.left.right.equalTo(self.contentView);
        make.height.mas_equalTo(150);
    }];
    [self.titleLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.thumbnailView.mas_bottom).offset(10);
        make.left.equalTo(self.contentView).offset(15);
        make.right.equalTo(self.contentView).offset(-15);
    }];
    [self.commentLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.titleLabel.mas_bottom).offset(5);
        make.left.equalTo(self.contentView).offset(15);
        make.bottom.equalTo(self.contentView.mas_bottom).offset(-10);
    }];
}

@end
