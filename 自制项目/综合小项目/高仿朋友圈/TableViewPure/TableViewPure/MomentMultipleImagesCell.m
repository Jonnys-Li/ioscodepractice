//
//  MomentMultipleImagesCell.m
//  TableViewPure
//
//  Created by zjs on 2026/1/29.
//

#import "MomentMultipleImagesCell.h"
#import <Masonry/Masonry.h>
#import <SDWebImage/SDWebImage.h>
static NSString *const kImageCellIdentifier =@"ImageCell";
@interface ImageCollectionViewCell : UICollectionViewCell
@property(nonatomic,strong) UIImageView *imageView;

@end
@implementation ImageCollectionViewCell

-(instancetype)initWithFrame:(CGRect)frame
{
    self=[super initWithFrame:frame];
    if (self) {
        self.imageView=[[UIImageView alloc]init];
        self.imageView.contentMode=UIViewContentModeScaleAspectFill;
        self.imageView.clipsToBounds=YES;
        self.imageView.layer.cornerRadius=4;
        self.imageView.backgroundColor=[UIColor lightGrayColor];
        [self.contentView addSubview:self.imageView];
        [self.imageView mas_makeConstraints:^(MASConstraintMaker *make)
         {
            make.edges.equalTo(self.contentView);
        }];
    }
    return self;
}


@end

@interface MomentMultipleImagesCell()<UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout>
@property (nonatomic,strong) MomentModel *currentModel;

@end

@implementation MomentMultipleImagesCell

-(instancetype) initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self =[super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setupCollectionView];
    }
    return self;
}
-(void) setupCollectionView
{
    UICollectionViewFlowLayout *layout=[[UICollectionViewFlowLayout alloc]init];
    layout.minimumLineSpacing=5;
    layout.minimumInteritemSpacing=5;
    
    self.imagesCollectionView =[[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    self.imagesCollectionView.backgroundColor=[UIColor clearColor];
    self.imagesCollectionView.dataSource=self;
    self.imagesCollectionView.delegate=self;
    self.imagesCollectionView.scrollEnabled=NO;
    [self.imagesCollectionView registerClass:[ImageCollectionViewCell class] forCellWithReuseIdentifier:kImageCellIdentifier];
    [self.contentView addSubview:self.imagesCollectionView];
    
    [self.imagesCollectionView mas_makeConstraints:^(MASConstraintMaker *make)
     {
        make.left.equalTo(self.contentLabel);
        make.top.equalTo(self.contentLabel.mas_bottom).offset(10);
        make.right.equalTo(self.contentView).offset(-15);
        make.bottom.equalTo(self.contentView).offset(-15);
    }];
}
-(void)configureWithModel:(MomentModel *)model
{
    [super configureWithModel:model];
    self.currentModel=model;
    [self.imagesCollectionView reloadData];
}

#pragma mark-UICollectionViewDataSource
-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
    return self.currentModel.imageUrls.count;
}
-(UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath
{
    ImageCollectionViewCell *cell=[collectionView dequeueReusableCellWithReuseIdentifier:kImageCellIdentifier forIndexPath:indexPath];
    if (indexPath.item<self.currentModel.imageUrls.count) {
        NSString *imageUrl =self.currentModel.imageUrls[indexPath.item];
        [cell.imageView sd_setImageWithURL:[NSURL URLWithString:imageUrl] placeholderImage:nil options:SDWebImageHighPriority];
    }
    return cell;
}


#pragma mark-UICollectionViewDelegateFlowLayout
-(CGSize) collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    CGFloat width =CGRectGetWidth(collectionView.frame);
    CGFloat itemwidth =(width -10)/3.0; //三列，间距10
    return CGSizeMake(itemwidth, itemwidth);
}

+(CGFloat) heightForModel:(MomentModel *)model width:(CGFloat)width
{
    CGFloat baseHeight=[super heightForModel:model width:width];
    if (model.imageUrls.count >0) {
        CGFloat cotentWidth =width -15 -15;
        
        CGFloat itemWidth =(cotentWidth - 10)/3.0;
        
        NSInteger rowCount =(model.imageUrls.count +2)/3;
        CGFloat imagesHeight =rowCount *itemWidth +(rowCount -1) *5;//行数 *高度 +间距
        baseHeight +=imagesHeight +10;
    }
    return baseHeight;
}

@end
