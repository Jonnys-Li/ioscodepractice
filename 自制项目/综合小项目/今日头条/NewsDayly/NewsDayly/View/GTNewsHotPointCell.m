//
//  GTNewsHotPointCell.m
//  NewsDayly
//
//  Created by zjs on 2026/1/14.
//

#import "GTNewsHotPointCell.h"
#import "GTNewsTableViewCell.h"
#import <Masonry/Masonry.h>

@implementation GTNewsHotPointCell

-(void)setupSubViews{
    [super setupSubViews];
    // 重新设置热点布局（图片更大）
    [self.thumbnailView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(self.contentView).offset(-15);
        make.centerY.equalTo(self.contentView);
        make.size.mas_equalTo(CGSizeMake(130, 90));
    }];
    [self.titleLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.contentView).offset(15);
        make.right.equalTo(self.thumbnailView.mas_left).offset(-15);
        make.top.equalTo(self.thumbnailView.mas_top);
    }];
    [self.commentLabel mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.contentView.mas_bottom).offset(-10);
        make.right.equalTo(self.thumbnailView.mas_left).offset(-15);
        make.left.equalTo(self.contentView.mas_left).offset(15);
    }];
}

@end
