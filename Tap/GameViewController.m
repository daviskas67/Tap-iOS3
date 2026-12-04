#import "GameViewController.h"
#include <stdlib.h>

@implementation GameViewController

- (void)loadView
{
    CGRect bounds = [[UIScreen mainScreen] bounds];
    UIView *root = [[UIView alloc] initWithFrame:bounds];
    root.backgroundColor = [UIColor colorWithRed:0.055 green:0.085 blue:0.15 alpha:1.0];
    self.view = root;
    [root release];

    CGFloat width = bounds.size.width;
    CGFloat height = bounds.size.height;

    titleLabel = [[UILabel alloc] initWithFrame:CGRectMake(12, 20, width - 24, 38)];
    titleLabel.text = @"Tap!";
    titleLabel.textAlignment = UITextAlignmentCenter;
    titleLabel.textColor = [UIColor whiteColor];
    titleLabel.font = [UIFont boldSystemFontOfSize:28.0];
    titleLabel.backgroundColor = [UIColor clearColor];
    [self.view addSubview:titleLabel];

    UILabel *hint = [[[UILabel alloc] initWithFrame:CGRectMake(12, 58, width - 24, 22)] autorelease];
    hint.text = @"30 SECONDS  /  TAP THE MOVING BUTTON";
    hint.textAlignment = UITextAlignmentCenter;
    hint.textColor = [UIColor colorWithRed:0.68 green:0.76 blue:0.88 alpha:1.0];
    hint.font = [UIFont boldSystemFontOfSize:10.0];
    hint.backgroundColor = [UIColor clearColor];
    [self.view addSubview:hint];

    UIView *scorePanel = [[[UIView alloc] initWithFrame:CGRectMake(16, 94, width - 32, 76)] autorelease];
    scorePanel.backgroundColor = [UIColor colorWithRed:0.12 green:0.18 blue:0.28 alpha:1.0];
    [self.view addSubview:scorePanel];

    scoreLabel = [[UILabel alloc] initWithFrame:CGRectMake(14, 8, (width - 60) / 2, 58)];
    scoreLabel.text = @"SCORE\n0";
    scoreLabel.numberOfLines = 2;
    scoreLabel.textAlignment = UITextAlignmentCenter;
    scoreLabel.textColor = [UIColor whiteColor];
    scoreLabel.font = [UIFont boldSystemFontOfSize:20.0];
    scoreLabel.backgroundColor = [UIColor clearColor];
    [scorePanel addSubview:scoreLabel];

    timeLabel = [[UILabel alloc] initWithFrame:CGRectMake(width / 2, 8, (width - 60) / 2, 58)];
    timeLabel.text = @"TIME\n30";
    timeLabel.numberOfLines = 2;
    timeLabel.textAlignment = UITextAlignmentCenter;
    timeLabel.textColor = [UIColor colorWithRed:1.0 green:0.77 blue:0.30 alpha:1.0];
    timeLabel.font = [UIFont boldSystemFontOfSize:20.0];
    timeLabel.backgroundColor = [UIColor clearColor];
    [scorePanel addSubview:timeLabel];

    messageLabel = [[UILabel alloc] initWithFrame:CGRectMake(12, 184, width - 24, 42)];
    messageLabel.text = @"Press START when you're ready.";
    messageLabel.textAlignment = UITextAlignmentCenter;
    messageLabel.textColor = [UIColor whiteColor];
    messageLabel.font = [UIFont systemFontOfSize:15.0];
    messageLabel.backgroundColor = [UIColor clearColor];
    [self.view addSubview:messageLabel];

    targetButton = [[UIButton buttonWithType:UIButtonTypeCustom] retain];
    targetButton.frame = CGRectMake((width - 76) / 2, height * 0.53, 76, 76);
    targetButton.backgroundColor = [UIColor colorWithRed:1.0 green:0.48 blue:0.12 alpha:1.0];
    [targetButton setTitle:@"TAP!" forState:UIControlStateNormal];
    [targetButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    targetButton.titleLabel.font = [UIFont boldSystemFontOfSize:19.0];
    [targetButton addTarget:self action:@selector(tapTarget) forControlEvents:UIControlEventTouchUpInside];
    targetButton.hidden = YES;
    [self.view addSubview:targetButton];

    startButton = [[UIButton buttonWithType:UIButtonTypeRoundedRect] retain];
    startButton.frame = CGRectMake((width - 180) / 2, height - 76, 180, 44);
    [startButton setTitle:@"START GAME" forState:UIControlStateNormal];
    startButton.titleLabel.font = [UIFont boldSystemFontOfSize:17.0];
    [startButton addTarget:self action:@selector(startGame) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:startButton];
}

- (void)startGame
{
    if (gameTimer != nil) {
        [gameTimer invalidate];
        [gameTimer release];
        gameTimer = nil;
    }

    score = 0;
    secondsLeft = 30;
    playing = YES;
    scoreLabel.text = @"SCORE\n0";
    timeLabel.text = @"TIME\n30";
    messageLabel.text = @"Go! Keep tapping the orange button.";
    targetButton.hidden = NO;
    startButton.hidden = YES;
    [self moveTarget];
    gameTimer = [[NSTimer scheduledTimerWithTimeInterval:1.0 target:self selector:@selector(tick) userInfo:nil repeats:YES] retain];
}

- (void)tapTarget
{
    if (!playing) return;

    score++;
    scoreLabel.text = [NSString stringWithFormat:@"SCORE\n%d", (int)score];
    [self moveTarget];
}

- (void)moveTarget
{
    CGFloat width = self.view.bounds.size.width;
    CGFloat height = self.view.bounds.size.height;
    CGFloat maxX = width - 92.0;
    CGFloat minY = height * 0.42;
    CGFloat maxY = height - 148.0;
    if (maxY < minY) maxY = minY;

    CGFloat x = 16.0 + (CGFloat)(arc4random() % (unsigned int)(maxX > 16.0 ? maxX - 16.0 : 1.0));
    CGFloat y = minY + (CGFloat)(arc4random() % (unsigned int)(maxY - minY + 1.0));
    targetButton.frame = CGRectMake(x, y, 76, 76);
}

- (void)tick
{
    if (!playing) return;
    secondsLeft--;
    timeLabel.text = [NSString stringWithFormat:@"TIME\n%d", (int)secondsLeft];

    if (secondsLeft <= 0) {
        playing = NO;
        [gameTimer invalidate];
        [gameTimer release];
        gameTimer = nil;
        targetButton.hidden = YES;
        messageLabel.text = [NSString stringWithFormat:@"TIME UP!  Final score: %d", (int)score];
        [startButton setTitle:@"PLAY AGAIN" forState:UIControlStateNormal];
        startButton.hidden = NO;
    }
}

- (void)dealloc
{
    if (gameTimer != nil) {
        [gameTimer invalidate];
        [gameTimer release];
    }
    [titleLabel release];
    [scoreLabel release];
    [timeLabel release];
    [messageLabel release];
    [targetButton release];
    [startButton release];
    [super dealloc];
}
@end
