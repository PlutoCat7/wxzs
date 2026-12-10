#import <Foundation/Foundation.h>

// One entry in the feature table. Drives both defaults and the settings UI.
@interface WXFeature : NSObject
@property (nonatomic, copy) NSString *key;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *group;
@property (nonatomic, copy) NSString *detail;
@property (nonatomic) BOOL implemented;   // NO = reserved slot, UI shows it disabled
@end

@interface WXConfig : NSObject
+ (instancetype)shared;
@property (nonatomic, readonly) NSArray<WXFeature *> *features;
- (BOOL)boolForKey:(NSString *)key;
- (void)setBool:(BOOL)value forKey:(NSString *)key;
@end

#define WXOn(k) ([[WXConfig shared] boolForKey:(k)])
