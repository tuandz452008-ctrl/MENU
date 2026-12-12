#import "TQTMenu.h"

@interface TQTMenu ()

@property (nonatomic, strong) UIView *panel;
@property (nonatomic, strong) NSMutableDictionary *settings;

@end

@implementation TQTMenu

+ (void)showMenuInViewController:(UIViewController *)controller {
    TQTMenu *menu = [[TQTMenu alloc] init];
    [menu displayInController:controller];
}

- (void)displayInController:(UIViewController *)controller {

    self.settings = [NSMutableDictionary dictionary];

    self.panel = [[UIView alloc] initWithFrame:
        CGRectMake(25, 100, 300, 390)];

    self.panel.backgroundColor =
        [UIColor colorWithRed:0.07 green:0.06 blue:0.13 alpha:0.97];

    self.panel.layer.cornerRadius = 18;
    self.panel.layer.borderWidth = 1.5;
    self.panel.layer.borderColor =
        [UIColor colorWithRed:0.65 green:0.2 blue:1 alpha:1].CGColor;

    self.panel.clipsToBounds = YES;

    UILabel *title = [[UILabel alloc]
        initWithFrame:CGRectMake(15, 12, 270, 35)];

    title.text = @"TQT MOD";
    title.textAlignment = NSTextAlignmentCenter;
    title.textColor = [UIColor systemPurpleColor];
    title.font = [UIFont boldSystemFontOfSize:25];

    [self.panel addSubview:title];

    UILabel *subtitle = [[UILabel alloc]
        initWithFrame:CGRectMake(15, 47, 270, 20)];

    subtitle.text = @"iOS CONTROL PANEL";
    subtitle.textAlignment = NSTextAlignmentCenter;
    subtitle.textColor = UIColor.lightGrayColor;
    subtitle.font = [UIFont systemFontOfSize:10];

    [self.panel addSubview:subtitle];

    NSArray *items = @[
        @"Feature 01",
        @"Feature 02",
        @"Feature 03",
        @"Feature 04",
        @"Feature 05",
        @"Feature 06"
    ];

    CGFloat y = 85;

    for (NSString *item in items) {

        UILabel *label = [[UILabel alloc]
            initWithFrame:CGRectMake(18, y, 175, 35)];

        label.text = item;
        label.textColor = UIColor.whiteColor;
        label.font = [UIFont systemFontOfSize:14];

        [self.panel addSubview:label];

        UISwitch *toggle = [[UISwitch alloc]
            initWithFrame:CGRectMake(225, y, 50, 30)];

        toggle.onTintColor = UIColor.systemPurpleColor;
        toggle.tag = (NSInteger)y;

        [toggle addTarget:self
                   action:@selector(toggleChanged:)
         forControlEvents:UIControlEventValueChanged];

        [self.panel addSubview:toggle];

        self.settings[item] = @NO;

        y += 43;
    }

    UIButton *close = [UIButton buttonWithType:UIButtonTypeSystem];

    close.frame = CGRectMake(20, 355, 260, 27);
    [close setTitle:@"CLOSE MENU" forState:UIControlStateNormal];

    [close setTitleColor:UIColor.whiteColor
                forState:UIControlStateNormal];

    close.backgroundColor = UIColor.systemPurpleColor;
    close.layer.cornerRadius = 8;

    [close addTarget:self
              action:@selector(closeMenu)
    forControlEvents:UIControlEventTouchUpInside];

    [self.panel addSubview:close];

    [controller.view addSubview:self.panel];
}

- (void)toggleChanged:(UISwitch *)sender {

    NSArray *keys = self.settings.allKeys;

    NSInteger index = (sender.tag - 85) / 43;

    if (index >= 0 && index < keys.count) {
        NSString *key = keys[index];
        self.settings[key] = @(sender.isOn);
    }
}

- (void)closeMenu {
    [self.panel removeFromSuperview];
}

@end
