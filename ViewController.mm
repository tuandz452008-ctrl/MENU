#import "TQTMenu.h"

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];

    static BOOL shown = NO;

    if (!shown) {
        shown = YES;
        [TQTMenu showMenuInViewController:self];
    }
}
