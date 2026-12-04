#import <UIKit/UIKit.h>

@interface GameViewController : UIViewController {
    UILabel *titleLabel;
    UILabel *scoreLabel;
    UILabel *timeLabel;
    UILabel *messageLabel;
    UIButton *targetButton;
    UIButton *startButton;
    NSTimer *gameTimer;
    NSInteger score;
    NSInteger secondsLeft;
    BOOL playing;
}
- (void)startGame;
- (void)tapTarget;
- (void)tick;
@end
