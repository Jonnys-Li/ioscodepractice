//
//  LBWGCDisCoverTableViewController.m
//  CaiPiao
//
//  Created by zjs on 2026/1/21.
//

#import "LBWGCDisCoverTableViewController.h"
#import "LBWDiscoverTableViewCell.h"

@interface LBWGCDisCoverTableViewController ()
@property(nonatomic,copy)NSArray *dataArray;

@end

@implementation LBWGCDisCoverTableViewController
- (instancetype)initWithStyle:(UITableViewStyle)style {
    //因为style是readonly类型，所以如果在创建之初没有规定样式，就会导致无法改变样式，所以把方法迁移到initWithstyle里面？-->非常可以，相当规范
    // 1. 这里强制指定为 Grouped 样式
    self = [super initWithStyle:UITableViewStyleGrouped];
    if (self) {
        // 2. 将原本在 LoadData 里的配置逻辑迁移到这里
        [self.tableView registerClass:[LBWDiscoverTableViewCell class] forCellReuseIdentifier:@"cellID"];
        
        // UITableViewController 默认就是 self，其实可以不写，写了也无妨
        self.tableView.delegate = self;
        self.tableView.dataSource = self;
        
        // 3. 设置自动行高计算
        self.tableView.estimatedRowHeight = 100;
        self.tableView.rowHeight = UITableViewAutomaticDimension;
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
}

#pragma mark - Table view data source

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 4;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 2;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
  
    LBWDiscoverTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"cellID" forIndexPath:indexPath];
    
    cell.contentView.backgroundColor=(indexPath.row %2 ==0)? [UIColor greenColor]:[UIColor systemGroupedBackgroundColor];
    return cell;
}
#pragma mark-delegate
//cell将要显示的时候调用
-(void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath
{
    //使用核心动画解决
    //1.get width
    CGFloat width=[UIScreen mainScreen].bounds.size.width;
    
    //2.直接对Layer进行平移（不影响View的TransForm）
    CABasicAnimation *animation=[CABasicAnimation animationWithKeyPath:@"transform.translation.x"];
    
    animation.fromValue=@(width);
    
    animation.toValue=@(0);
    /*
     
     
      //还可以这么写
     CABasicAnimation *animation =[CABasicAnimation animationWithKeyPath:NSStringFromSelector(@selector(transform))];
     //确定是只变化X的
     aniamtion.fromValue=[NSValue valueWithCATransform3D:CATransform3DMakeTranslation(width,0,0)];
     //回到过去（设定一个结束状态）
     animaton.toVlaue=[NSValue valueWithCATransform3D:CATransform3DIdentity];
     */
    
    
    //移动到原始位置
    //time
    animation.duration=0.6;
    animation.timingFunction=[CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseOut];
    //给不同的行增加延迟
    animation.beginTime=CACurrentMediaTime()+(0.05 * indexPath.row);
    //把动画加载cell.layer上
    [cell.layer addAnimation:animation forKey:@"slideIn"];
}


-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    //1.立即取消选中状态
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    //2.获取当前cell的自定义动画
    LBWDiscoverTableViewCell *cell=[tableView cellForRowAtIndexPath:indexPath];
    [UIView animateWithDuration:0.1 animations:^{
        cell.transform=CGAffineTransformMakeScale(0.95, 0.95);
        cell.transform=CGAffineTransformMakeRotation(0.95);
    }completion:^(BOOL finished)
     {
        [UIView animateWithDuration:0.1 animations:^{
            cell.transform=CGAffineTransformIdentity;
        }];
    }];
}
-(void)handleSectionAtIndexPath:(NSIndexPath *)indexPath{
    if (indexPath.section==0) {
        NSLog(@"111");
        
    }else{
        NSLog(@"222");
    }
}
// //*方案A，没有效果，强制布局也不能逃脱约束陷阱*
// - (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
//     // 1. 设定初始状态：瞬间移动到屏幕右侧
//     CGFloat screenWidth = self.view.bounds.size.width;
//     cell.transform = CGAffineTransformMakeTranslation(screenWidth, 0);
//
//     // 2. 提交动画：让它回到原始位置 (CGAffineTransformIdentity)
//     // 增加一点点延迟 delay，可以让动画看起来更像是一个接一个飞入
//     [UIView animateWithDuration:1.0
//                           delay:0.05 * (indexPath.row % 10) // 交错掉落感
//          usingSpringWithDamping:0.8
//           initialSpringVelocity:0.5
//                         options:UIViewAnimationOptionCurveEaseInOut
//                      animations:^{
//         cell.transform = CGAffineTransformIdentity;
//     } completion:nil];
// }


//
// **方案B，有效果，但是屏幕会闪烁一下 ,再加载动画（太晚）**
//- (void)viewDidAppear:(BOOL)animated
//{
//    [super viewDidAppear: animated];
//    //1.拿到当前屏幕上的所有可见的cells
//    NSArray *cells=self.tableView.visibleCells;
//    CGFloat width=CGRectGetWidth(self.view.bounds);
//    //遍历这些cell，先给他们瞬移后后侧并藏起来
//    for (UITableViewCell *cell in cells) {
//        cell.transform=CGAffineTransformMakeTranslation(width, 0);
//        cell.alpha=0;
//    }
//    //依此飞入
//    for (int i=0; i<cells.count; i++) {
//        UITableViewCell *cell=cells[i];
//        [UIView animateWithDuration:0.7 delay:0.1*i usingSpringWithDamping:0.7 initialSpringVelocity:0.5 options:UIViewAnimationOptionCurveEaseIn animations:^{
//            cell.transform=CGAffineTransformIdentity;
//            cell.alpha=1;
//        } completion:nil];
//    }
//}



/**
    *其他方案*
 
 */
@end
