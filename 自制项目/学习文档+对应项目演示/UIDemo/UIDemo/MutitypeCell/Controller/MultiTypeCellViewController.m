//
//  MultiTypeCellViewController.m
//  UIDemo
//
//  Created by zjs on 2026/1/27.
//

/*
 1.多type cell的管理
 - 不同数据对应不同cell
     - 列表中的不同数据类型需要不同的cell样式
     - 例如：文本，图片，视频
     - 需要在cellForRowAtIndexPath中根据数据类型不同返回不同的cell
 - cell的类型管理
 ```objc
 typedef NS_ENUM(NSInteger,CellType){
    CellTypeText,
    CellTypeImage,
    CellTypeVideo
 };
 -(UITableViewCell*)tableView:(UITableView*)tableView cellForRowAtIndexPath:(NSIndexPath*)indexPath
 {
 DataModel *model=self.dataArray[indexPath.row];
 switch (model.cellType) {
 Case CellTypeText:
    return [self textCellForTableView:tableView indexPath:indexPath model:model];
 ...
 }
 }
 ```
 2.工厂模式
 - 工厂模式的优势
    - 将Cell创建逻辑集中管理
    - 便于维护和拓建
    - 代码结构更清晰
- 实现方式
 ```objc
 //cellFactory.h
 @interface CellFactory :NSObject
 +(UITableViewCell *) cellForTableView:(UITableView *) tableView
 dataModel :(DataModel *) model
 indexPath:(NSIndexPath *) indexPath;
 @end
 //CellFactory.m
 +(UITableViewCell *) cellForTableView:(UITableView *) tableView
 dataModel :(DataModel *) model
 indexPath:(NSIndexPath *) indexPath{
 
 NSString *identifier=[self identifierForCellType:model.cellType];
 UItableViewCell *cell=[tableView dequeReusableCellWithIdentifier forIndexPath:indexPath];
 switch(model.cellType)
    case...
 }
 ```
 
 */

#import "MultiTypeCellViewController.h"
#import "DataModel.h"
#import "CustomTableViewCell.h"
@interface MultiTypeCellViewController ()<UITableViewDataSource,UITableViewDelegate>
@property(nonatomic,strong)UITableView *tableView;
@property(nonatomic,strong)NSArray<DataModel *> *dataArray;
@end

@implementation MultiTypeCellViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title=@"Muti TYPE CELL";
}
-(void)setupTableView{
    
}
-(void)loadData{
    
}


#pragma mark-TableViewDataSource
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.dataArray.count;
}

-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
   
    CustomTableViewCell *cell=[self.tableView dequeueReusableCellWithIdentifier:@"MutiID" forIndexPath:indexPath];
    DataModel *model=self.dataArray[indexPath.row];
    [cell configureWithModel:model];
    return cell;
}


-(NSString *)identifierForCellType:(CellType)type{
    switch (type) {
        case CellTypeText:
            return @"TextCell";
        case CellTypeImage:
            return @"ImageCell";
        case CellTypeVideo:
            return @"VideoCell";
    }
}


#pragma mark-delegate
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    //根据不同类型返回不同高度
    DataModel *model=self.dataArray[indexPath.row];
    switch (model.cellType) {
        case CellTypeText:
            return UITableViewAutomaticDimension;
        case CellTypeImage:
            return 200;
        case CellTypeVideo:
            return 300;
    }
}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    DataModel *model=self.dataArray[indexPath.row];
    NSLog(@"点击了类型为%ld的cell",(long)model.cellType);
}
@end
