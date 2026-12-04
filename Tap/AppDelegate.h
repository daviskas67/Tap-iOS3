#import <UIKit/UIKit.h>

@class GameViewController;

@interface AppDelegate : NSObject <UIApplicationDelegate> {
    UIWindow *window;
    GameViewController *gameViewController;
}
@property (nonatomic, retain) UIWindow *window;
@property (nonatomic, retain) GameViewController *gameViewController;
@end
