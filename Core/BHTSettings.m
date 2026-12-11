//
//  BHTSettings.m（XEnhanced 用 shim）
//  NeoFreeBird
//
//  BHTSettings.h を参照。以下のデフォルトは、WebLogin 仕組みが読む
//  唯一の2キーについて NeoFreeBird の設定レジストリ
//  （src/Core/BHTSettings.m）を反映する：@"reply_in_webview" は NO、
//  @"show_account_location" は YES がデフォルト。未知のキーは NO がデフォルトで、
//  元の nil デフォルトの挙動に合わせる。
//

#import "BHTSettings.h"

@implementation BHTSettings

+ (BOOL)boolForKey:(NSString*)key {
    id value = [[NSUserDefaults standardUserDefaults] objectForKey:key];
    if (value != nil) {
        return [value boolValue];
    }
    static NSDictionary<NSString*, NSNumber*>* defaults = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        defaults = @{
            @"reply_in_webview": @NO,
            @"show_account_location": @YES,
        };
    });
    return [defaults[key] boolValue];
}

@end
