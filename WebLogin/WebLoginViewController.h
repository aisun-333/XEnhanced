//
//  WebLoginViewController.h
//  NeoFreeBird
//
//  WebView の Cookie ログイン。X は従来のログインエンドポイントを廃止した。
//  ログインするには、WebView 経由でアカウントの Web Cookie を収集し、
//  その Cookie を OAuth1 トークンであるかのように保存する必要がある。収集した Cookie で
//  ネイティブのリクエストに再署名する処理は WebCreateTweet.x が担うため、アプリが不機嫌になることはない。
//

#import <UIKit/UIKit.h>

@interface WebLoginViewController : UIViewController
+ (void)presentLoginFrom:(UIViewController*)presenter;

+ (UINavigationController*)loginRootNavigationController;
@end
