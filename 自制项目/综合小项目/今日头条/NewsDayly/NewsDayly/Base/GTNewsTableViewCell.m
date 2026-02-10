//
//  GTNewsTableViewCell.m
//
//
//  Created by zjs on 2026/1/14.
//

#import "GTNewsTableViewCell.h"
#import <Masonry/Masonry.h>
#import <SDWebImage/SDWebImage.h>
@interface GTNewsTableViewCell()
// 在类扩展中重新声明为 readwrite，以便在实现中设置
@property(nonatomic,strong,readwrite)UILabel *titleLabel;
@property(nonatomic,strong,readwrite)UIImageView *thumbnailView;
@property(nonatomic,strong,readwrite)UILabel *commentLabel;
@end

@implementation GTNewsTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle: style reuseIdentifier:reuseIdentifier]) {
        [self setupSubViews];
        
    }      return self;
}
- (void)setupSubViews{
    //图片加载
    self.thumbnailView=[[UIImageView alloc]init];
    self.thumbnailView.contentMode=UIViewContentModeScaleAspectFill;
    self.thumbnailView.clipsToBounds=YES;
    [self.contentView addSubview:self.thumbnailView];
    //标题加载
    self.titleLabel=[[UILabel alloc]init];
    self.titleLabel.numberOfLines=2;
    self.titleLabel.font=[UIFont systemFontOfSize:16];
    [self.contentView addSubview:self.titleLabel];
    //底部label加载
    self.commentLabel=[[UILabel alloc]init];
    self.commentLabel.font=[UIFont systemFontOfSize:12];
    [self.contentView addSubview:self.commentLabel];
    //使用Masonry布局
    [self.thumbnailView mas_makeConstraints:^(MASConstraintMaker * make)
     {
        make.right.equalTo(self.contentView).offset(-15);
        make.centerY.equalTo(self.contentView);
        make.size.mas_equalTo(CGSizeMake(110, 75));
    }];
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.left.equalTo(self.contentView).offset(15);
        make.right.equalTo(self.thumbnailView.mas_left).offset(-15);
        make.top.equalTo(self.thumbnailView.mas_top);
    }];
    
    [self.commentLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.contentView.mas_bottom).offset(-10);
        make.right.equalTo(self.thumbnailView.mas_left).offset(-15);
        make.left.equalTo(self.contentView.mas_left).offset(15);
    }];
    
}
-(void)layoutWithModel:(GTNewsItem *)model{
    self.titleLabel.text=model.title;
    self.commentLabel.text = [NSString stringWithFormat:@"%ld 评论", (long)model.comments];
    [self.thumbnailView sd_setImageWithURL:[NSURL URLWithString:model.thumbnail]placeholderImage:[UIImage imageNamed:@"palcehoder"] ];
}


@end
