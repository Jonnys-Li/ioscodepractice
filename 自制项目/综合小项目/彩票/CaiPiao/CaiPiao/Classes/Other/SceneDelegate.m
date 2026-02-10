//
//  SceneDelegate.m
//  CaiPiao
//
//  Created by zjs on 2026/1/21.
//

#import "SceneDelegate.h"
#import "LBWTabBarController.h"
@interface SceneDelegate ()

@end

@implementation SceneDelegate
//对于新项目：
//1.确定主框架
//2。确定开发方式
//3.确定功能配置
//tabbar的事情，肯定不能放在scene里面
//自定义
/**
 1.自定义控制器：一般都需要自定义（要处理复杂的业务逻辑）
 
 2.自定义控件：当系统的需求不能满足的时候需要自定义，（先还原系统原有方法，再增加自己的方法）
 button，模型，cell
 //文件夹结构（MVC）
 1.让更多的功能复用
 2.方便多人协作
 3.当程序出现bug可以快速定位
 
 
 */

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
// //1.创建窗口
//    UIWindowScene *windowScene=(UIWindowScene *)scene;
//    self.window=[[UIWindow alloc]initWithWindowScene:windowScene];
//    //2.设置窗口的跟控制器
//    //3.创建窗口的根控制器
//    LBWTabBarController *tabbarVC=[[LBWTabBarController alloc]init];
//    self.window.rootViewController=tabbarVC;
//    //4.让窗口显示
//    [self.window makeKeyAndVisible];
    UIWindowScene *windwonScene=(UIWindowScene *)scene;
    self.window=[[UIWindow alloc]initWithWindowScene:windwonScene];
    //设置窗口的根控制器
    LBWTabBarController *tabbarVC=[[LBWTabBarController alloc]init];
    self.window.rootViewController=tabbarVC;
    
    [self.window makeKeyAndVisible];

}


- (void)sceneDidDisconnect:(UIScene *)scene {
    // Called as the scene is being released by the system.
    // This occurs shortly after the scene enters the background, or when its session is discarded.
    // Release any resources associated with this scene that can be re-created the next time the scene connects.
    // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
}


- (void)sceneDidBecomeActive:(UIScene *)scene {
    // Called when the scene has moved from an inactive state to an active state.
    // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
}


- (void)sceneWillResignActive:(UIScene *)scene {
    // Called when the scene will move from an active state to an inactive state.
    // This may occur due to temporary interruptions (ex. an incoming phone call).
}


- (void)sceneWillEnterForeground:(UIScene *)scene {
    // Called as the scene transitions from the background to the foreground.
    // Use this method to undo the changes made on entering the background.
}


- (void)sceneDidEnterBackground:(UIScene *)scene {
    // Called as the scene transitions from the foreground to the background.
    // Use this method to save data, release shared resources, and store enough scene-specific state information
    // to restore the scene back to its current state.
}


@end
