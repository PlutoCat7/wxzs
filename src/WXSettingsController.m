#import <objc/runtime.h>
#import "WXSettingsController.h"
#import "WXConfig.h"

@implementation WXSettingsController {
    NSArray<NSString *> *_groups;
    NSDictionary<NSString *, NSArray<WXFeature *> *> *_byGroup;
}

+ (void)presentFromTopController {
    UIWindow *win = nil;
    for (UIScene *sc in UIApplication.sharedApplication.connectedScenes) {
        if ([sc isKindOfClass:UIWindowScene.class]) {
            for (UIWindow *w in ((UIWindowScene *)sc).windows) if (w.isKeyWindow) { win = w; break; }
        }
        if (win) break;
    }
    UIViewController *top = win.rootViewController;
    while (top.presentedViewController) top = top.presentedViewController;
    if (!top) return;
    if ([top isKindOfClass:UINavigationController.class]) {
        UIViewController *first = ((UINavigationController *)top).viewControllers.firstObject;
        if ([first isKindOfClass:self]) return;   // already showing
    }
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:[[self alloc] initWithStyle:UITableViewStyleInsetGrouped]];
    [top presentViewController:nav animated:YES completion:nil];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"WXZS";
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self action:@selector(close)];
    NSMutableArray *groups = [NSMutableArray array];
    NSMutableDictionary *by = [NSMutableDictionary dictionary];
    for (WXFeature *f in WXConfig.shared.features) {
        if (!by[f.group]) { by[f.group] = [NSMutableArray array]; [groups addObject:f.group]; }
        [(NSMutableArray *)by[f.group] addObject:f];
    }
    _groups = groups; _byGroup = by;
}

- (void)close { [self dismissViewControllerAnimated:YES completion:nil]; }

- (NSInteger)numberOfSectionsInTableView:(UITableView *)t { return _groups.count; }
- (NSString *)tableView:(UITableView *)t titleForHeaderInSection:(NSInteger)s { return _groups[s]; }
- (NSInteger)tableView:(UITableView *)t numberOfRowsInSection:(NSInteger)s { return _byGroup[_groups[s]].count; }

- (UITableViewCell *)tableView:(UITableView *)t cellForRowAtIndexPath:(NSIndexPath *)ip {
    WXFeature *f = _byGroup[_groups[ip.section]][ip.row];
    UITableViewCell *c = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:nil];
    c.textLabel.text = f.title;
    c.detailTextLabel.text = f.implemented ? f.detail : @"尚未实现";
    c.detailTextLabel.textColor = UIColor.secondaryLabelColor;
    c.selectionStyle = UITableViewCellSelectionStyleNone;
    UISwitch *sw = [UISwitch new];
    sw.on = [WXConfig.shared boolForKey:f.key];
    sw.enabled = f.implemented;
    objc_setAssociatedObject(sw, "wxkey", f.key, OBJC_ASSOCIATION_COPY_NONATOMIC);
    [sw addTarget:self action:@selector(toggled:) forControlEvents:UIControlEventValueChanged];
    c.accessoryView = sw;
    return c;
}

- (void)toggled:(UISwitch *)sw {
    NSString *key = objc_getAssociatedObject(sw, "wxkey");
    if (key) [WXConfig.shared setBool:sw.on forKey:key];
}
@end
