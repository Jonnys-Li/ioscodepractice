//
//  ViewController.m
//  mutiTypeCell
//
//  Created by zjs on 2026/1/30.
//

#import "ViewController.h"
#import "LBWModel.h"
#import "LBWTextCell.h"
#import "LBWImageCell.h"
#import "LBWMixedCell.h"
#import <Masonry/Masonry.h>
#import <SDWebImage/SDWebImage.h>


@interface ViewController ()<UICollectionViewDataSource,UICollectionViewDelegate,UICollectionViewDelegateFlowLayout>
@property(nonatomic,strong)UICollectionView *collectionView;
@property(nonatomic,strong)NSMutableArray<LBWModel*> *dataArray;
@end

@implementation ViewController
-(void)viewDidLoad
{
    [super viewDidLoad];
    self.title=@"LBWMutiTypeCell";
    [self setupViews];
    [self LoadData];
}
-(void)setupViews
{
    /*
     
     @property (nonatomic) CGFloat minimumLineSpacing;
     @property (nonatomic) CGFloat minimumInteritemSpacing;
     @property (nonatomic) CGSize itemSize;
     @property (nonatomic) CGSize estimatedItemSize API_AVAILABLE(ios(8.0)); // defaults to CGSizeZero - setting a non-zero size enables cells that self-size via -preferredLayoutAttributesFittingAttributes:
     @property (nonatomic) UICollectionViewScrollDirection scrollDirection; // default is UICollectionViewScrollDirectionVertical
     @property (nonatomic) CGSize headerReferenceSize;
     @property (nonatomic) CGSize footerReferenceSize;
     @property (nonatomic) UIEdgeInsets sectionInset;
     */
    UICollectionViewFlowLayout *layout=[[UICollectionViewFlowLayout alloc]init];
    layout.minimumLineSpacing=10;
    layout.minimumInteritemSpacing=10;
    layout.sectionInset=UIEdgeInsetsMake(10, 10, 10, 10);
    
    
    self.collectionView=[[UICollectionView alloc]initWithFrame:self.view.bounds collectionViewLayout:layout];
    self.collectionView.delegate=self;
    self.collectionView.dataSource=self;
    [self.view addSubview:self.collectionView];
    [self.collectionView registerClass:[LBWTextCell class] forCellWithReuseIdentifier:@"cellTXT"];
    [self.collectionView registerClass:[LBWImageCell class] forCellWithReuseIdentifier:@"cellIMG"];
    [self.collectionView registerClass:[LBWMixedCell class] forCellWithReuseIdentifier:@"cellMIX"];
}

-(void)LoadData
{
    self.dataArray=[NSMutableArray array];
    for (int i=0; i<20; i++) {
        NSInteger type=i%3;
        NSString *title=[NSString stringWithFormat:@"LBW DE TITLE ! %ld",(long)(i+1)];
        NSString *subTitle= [NSString stringWithFormat:@"LBW DE SUBTITLE ! %ld",(long)(i+1)];
        NSString *imgURL= [NSString stringWithFormat:@"https://picsum.photos/200/200?random=%ld",(long)(i+1)];
        LBWModel *model=[LBWModel ModelWithType:type Title:title SubTitle:subTitle ImgURL:imgURL];
        [self.dataArray addObject:model];
    }
    [self.collectionView reloadData];
}
#pragma mark-datasource
-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section
{
    return self.dataArray.count;
}
 -(UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath
  {
      LBWModel *model=self.dataArray[indexPath.item];
      switch (model.type) {
          case LBWCellTYpeTxt:
          {
              LBWTextCell *cell=[collectionView dequeueReusableCellWithReuseIdentifier:@"cellTXT" forIndexPath:indexPath];
              [cell CellWithTxtModel:model];
              return cell;
          }
          case LBWCellTYpeImg:
          {
              LBWImageCell *cell=[collectionView dequeueReusableCellWithReuseIdentifier:@"cellIMG" forIndexPath:indexPath];
              [cell CellWithImgModel:model];
              return cell;
          }
          case LBWCellTYpeMix:
          {
              LBWMixedCell *cell=[collectionView dequeueReusableCellWithReuseIdentifier:@"cellMIX" forIndexPath:indexPath];
              [cell CellWithMixModel:model];
              return cell;
          }
      }
}
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    CGFloat width=(collectionView.bounds.size.width -30)/2;
    LBWModel *model=self.dataArray[indexPath.item];
    switch (model.type) {
        case LBWCellTYpeTxt:
            return CGSizeMake(width, 120);
        case LBWCellTYpeImg:
            return CGSizeMake(width, 150);
        case LBWCellTYpeMix:
            return CGSizeMake(width, 180);
    }
}
@end
