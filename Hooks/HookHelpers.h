//  XEnhanced 連携向けに NeoFreeBird の src/Hooks/HookHelpers.h から切り出した、
//  WebCreateTweet フックグループ向けの最小限の互換ヘッダー。
//
//  元の HookHelpers.h は NeoFreeBird のヘッダーツリー全体
//  （Headers/、Theme/、Padlock/、Settings/、CustomTabBar/、...）を取り込み、
//  無関係なフックグループ向けのヘルパーを宣言する。WebCreateTweet ファイルが使うのは：
//    - Foundation/UIKit/WebKit/objc の imports、
//    - BHTBundle / BHTSettings（ここでは Core/ の shim が提供）、
//    - WebClientBearer / NativeClientBearer 定数（以下、原文どおり）、
//    - ホストアプリの T1WebViewController イニシャライザの宣言。
//  残すのはこれらだけ。WebLogin 仕組みのコンパイルや実行に
//  元のヘッダーのそれ以外は不要である。
//
//  以下のホストクラスの宣言は NeoFreeBird の
//  src/Headers/T1Headers.h から原文どおりコピーしたもの。省略できない：ARC では、
//  翻訳単位内のどのインターフェースも宣言していない selector を id/Class の
//  レシーバーに送ると、ハードエラーになる（"no known class/instance method for
//  selector"）。WebSession.m は +sharedHostViewController / -currentAccount を
//  送り（T1HostViewController 経由）、WebCreateTweetWebView.m は -account
//  （T1WebViewController）を送るため、実行時に respondsToSelector: で
//  ガードされていても、これらの宣言がここに必要である。

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <WebKit/WebKit.h>
#import <objc/message.h>
#import <objc/runtime.h>
#import <string.h>
#import <math.h>
#import "Core/BHTBundle.h"
#import "Core/BHTSettings.h"

static NSString* const WebClientBearer = @"Bearer "
                                         @"AAAAAAAAAAAAAAAAAAAAANRILgAAAAAAnNwIzUejRCOuH5E6I8xnZz4puT"
                                         @"s%3D1Zv7ttfk8LF81IUq16cHjhLTvJu4FA33AGWWjCpTnA";

static NSString* const NativeClientBearer =
    @"Bearer "
    @"AAAAAAAAAAAAAAAAAAAAAAj4AQAAAAAAPraK64zCZ9CSzdLesbE7LB%2Bw4uE%"
    @"3DVJQREvQNCZJNiz3rHO7lOXlkVOQkzzdsgu6wWgcazdMUaGoUGm";


// ホストアプリの view controller の最小限の宣言。WebCreateTweet グループが送る
// selector のみを対象とする。クラス自体は実行時にホストアプリが
// 提供する。これらの宣言はコンパイル時のみ。
// NeoFreeBird の src/Headers/T1Headers.h から原文どおりコピー。
@interface T1HostViewController : UIViewController
+ (instancetype)sharedHostViewController;
- (id)currentAccount;
@end

@interface T1BaseWebViewController : UIViewController
- (instancetype)initWithURL:(NSURL*)url;
- (instancetype)initWithAccount:(id)account;
- (void)setRootURL:(NSURL*)url;
- (void)setCurrentURL:(NSURL*)url;
@property (nonatomic, readonly) NSURL* currentURL;
- (WKWebView*)webView;
@end

@interface T1WebViewController : T1BaseWebViewController
- (instancetype)initWithRootURL:(NSURL*)rootURL
                        account:(id)account
             shouldAuthenticate:(BOOL)shouldAuthenticate
      shouldPresentAsNativePage:(BOOL)shouldPresentAsNativePage
                   sourceStatus:(id)sourceStatus
                scribeComponent:(id)scribeComponent
               scribeParameters:(id)scribeParameters;
@property (nonatomic, strong) id account;
@end

#import "WebCreateTweet/WebCreateTweet.h"
