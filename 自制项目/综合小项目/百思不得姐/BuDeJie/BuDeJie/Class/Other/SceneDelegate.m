//
//  SceneDelegate.m
//  BuDeJie
//
//  Created by zjs on 2026/2/3.
//

#import "SceneDelegate.h"

#import "LBWAddViewController.h"
@interface SceneDelegate ()

@end

@implementation SceneDelegate
//项目中谁的事情谁管理，所以抽离复杂逻辑

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    UIWindowScene *windowscene = (UIWindowScene*)scene;
    self.window = [[UIWindow alloc] initWithWindowScene:windowscene];
    
    LBWAddViewController *adVC=[[LBWAddViewController alloc]init];
    self.window.rootViewController = adVC;
    [self.window makeKeyAndVisible];
}
- (void)sceneDidDisconnect:(UIScene *)scene {

}


- (void)sceneDidBecomeActive:(UIScene *)scene {

}


- (void)sceneWillResignActive:(UIScene *)scene {

}


- (void)sceneWillEnterForeground:(UIScene *)scene {

}


- (void)sceneDidEnterBackground:(UIScene *)scene {

}


@end
