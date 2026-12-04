#import "AppDelegate.h"
#import "GameViewController.h"

@implementation AppDelegate
@synthesize window;
@synthesize gameViewController;

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions
{
    CGRect screenBounds = [[UIScreen mainScreen] bounds];
    self.window = [[[UIWindow alloc] initWithFrame:screenBounds] autorelease];
    self.gameViewController = [[[GameViewController alloc] init] autorelease];

    /* iOS 3 does not have the modern window.rootViewController setup. */
    [self.window addSubview:self.gameViewController.view];
    [self.window makeKeyAndVisible];
    return YES;
}

- (void)dealloc
{
    [gameViewController release];
    [window release];
    [super dealloc];
}
@end
