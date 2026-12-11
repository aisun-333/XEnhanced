#import <Foundation/Foundation.h>
#import <WebKit/WebKit.h>

// ログイン、アプリのライフサイクル、その他の Web フックと共有するアカウント／セッションへのアクセス。
void prewarmWebCookiesIfNeeded(void);
void maybeHandleHarvestWebView(__unsafe_unretained id webViewController);
id accountForAuthenticatedWebView(void);
void webLoginDidCaptureCookies(NSString* userID, NSString* username,
                               NSDictionary<NSString*, NSString*>* cookiePairs);
BOOL isCookieLoginUserID(NSString* userID);
NSDictionary* currentWebCredentials(void);

// Cookie ログイン用 WebView フック。準備されたリクエストが nil の場合は、seeding が終わるまでキューに入れる。
NSDictionary* BHTCachedWebSessionForAccount(id account);
void BHTRememberWebViewSession(id controller, NSDictionary* session);
void BHTCaptureWebViewSession(id controller, id account);
void BHTSeedCookieLoginConfiguration(id controller, id configuration, id result);
NSURLRequest* BHTPrepareCookieLoginLoad(WKWebView* webView, NSURLRequest* request);

// ネットワークフック。書き換えられたリクエストが nil の場合は、ネイティブのリクエストには手を付けない。
NSMutableURLRequest* BHTWebRequestFromNativeSend(NSURLRequest* request);
void BHTPrepareWebTaskForResume(NSURLSessionTask* task);
void BHTWatchCreateTweetTask(id task, NSURLRequest* request);
