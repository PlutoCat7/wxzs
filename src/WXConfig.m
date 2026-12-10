#import "WXConfig.h"

@implementation WXFeature
@end

static NSString *const kSuite = @"com.wxzs.tweak";

@implementation WXConfig {
    NSUserDefaults *_defaults;
    NSArray<WXFeature *> *_features;
}

+ (instancetype)shared {
    static WXConfig *s; static dispatch_once_t once;
    dispatch_once(&once, ^{ s = [WXConfig new]; });
    return s;
}

- (instancetype)init {
    if ((self = [super init])) {
        _defaults = [[NSUserDefaults alloc] initWithSuiteName:kSuite];
        _features = [self buildFeatures];
    }
    return self;
}

static WXFeature *F(NSString *group, NSString *key, NSString *title, NSString *detail, BOOL done) {
    WXFeature *f = [WXFeature new];
    f.group = group; f.key = key; f.title = title; f.detail = detail; f.implemented = done;
    return f;
}

- (NSArray<WXFeature *> *)buildFeatures {
    // implemented=NO entries are placeholders for later phases.
    return @[
        F(@"消息", @"revoke.block",   @"防撤回", @"拦截对方撤回并保留原消息", YES),
        F(@"消息", @"msg.time",       @"消息时间显示", @"", NO),
        F(@"消息", @"msg.preview",    @"消息预览", @"", NO),
        F(@"语音", @"voice.forward",  @"语音转发", @"", NO),
        F(@"语音", @"voice.totext",   @"语音转文字", @"", NO),
        F(@"语音", @"voice.mp3",      @"语音转 MP3", @"", NO),
        F(@"通话与通知", @"callkit",  @"CallKit", @"", NO),
        F(@"通话与通知", @"notice",   @"自定义通知", @"", NO),
        F(@"自动化", @"auto.reply",   @"自动回复", @"", NO),
        F(@"自动化", @"auto.keyword", @"关键词回复", @"", NO),
        F(@"自动化", @"auto.verify",  @"自动通过好友", @"", NO),
        F(@"自动化", @"task.timed",   @"定时/群发任务", @"", NO),
        F(@"群管理", @"room.welcome", @"入群欢迎语", @"", NO),
        F(@"群管理", @"room.keykick", @"关键词移出群成员", @"", NO),
        F(@"外观", @"ui.theme",       @"主题", @"", NO),
        F(@"外观", @"ui.font",        @"自定义字体", @"", NO),
        F(@"AI", @"ai.chat",          @"ChatGPT 助手", @"", NO),
    ];
}

- (NSArray<WXFeature *> *)features { return _features; }
- (BOOL)boolForKey:(NSString *)key { return [_defaults boolForKey:key]; }
- (void)setBool:(BOOL)value forKey:(NSString *)key { [_defaults setBool:value forKey:key]; }
@end
