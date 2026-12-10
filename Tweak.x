#import <UIKit/UIKit.h>
#import "src/WXConfig.h"
#import "src/WXSettingsController.h"

// ---- Entry: three-finger long press on any key window opens settings ----
%hook UIWindow
- (void)becomeKeyWindow {
    %orig;
    static const void *kInstalled = &kInstalled;
    if (objc_getAssociatedObject(self, kInstalled)) return;
    objc_setAssociatedObject(self, kInstalled, @YES, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    UILongPressGestureRecognizer *g = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(wxzs_openSettings:)];
    g.numberOfTouchesRequired = 3;
    g.minimumPressDuration = 1.0;
    g.cancelsTouchesInView = NO;
    [self addGestureRecognizer:g];
}
%new
- (void)wxzs_openSettings:(UILongPressGestureRecognizer *)g {
    if (g.state == UIGestureRecognizerStateBegan) [WXSettingsController presentFromTopController];
}
%end

// ---- Anti-revoke ----
// UNVERIFIED against current WeChat: selector name comes from the reference
// plugin's metadata. Needs checking on a device with a class-dump of the target build.
%hook CMessageMgr
- (void)onRevokeMsg:(id)arg1 {
    if (WXOn(@"revoke.block")) {
        NSLog(@"[WXZS] revoke blocked");
        return;
    }
    %orig;
}
%end
