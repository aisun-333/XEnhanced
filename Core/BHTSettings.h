//
//  BHTSettings.h（XEnhanced 用 shim）
//  NeoFreeBird
//
//  XEnhanced に組み込んだ WebLogin 仕組み向けの互換 shim。
//  元の BHTSettings は NeoFreeBird の設定 UI 全体向けの
//  679行の設定レジストリである。WebLogin 仕組みが呼ぶのは
//  +boolForKey: だけ（WebSession.m、@"reply_in_webview" と
//  @"show_account_location" 用）なので、この shim はまさにその入口を
//  同じ意味で提供する：NSUserDefaults の値があればそれを、なければ
//  レジストリのデフォルトを返す。
//

#import <Foundation/Foundation.h>

@interface BHTSettings : NSObject

+ (BOOL)boolForKey:(NSString*)key;

@end
