#import "../HookHelpers.h"
#import "WebCreateTweet.h"

extern NSString* const BHTWebSessionUserAgent;

// モジュール非公開のインターフェース：セッションの状態とそのロックは WebSession.m 内に留める。
BOOL BHTNativeCreateTweetInterceptEnabled(void);
void BHTStoreWebCookies(NSArray<NSHTTPCookie*>* cookies);
void BHTHarvestSharedCookies(void);
NSDictionary* BHTCurrentWebSessionCookies(void);
NSDictionary* BHTCachedWebSessionForUserID(NSString* userID);
NSString* BHTCurrentWebUserID(void);
BOOL BHTResolveWebCredentials(NSString* userID, NSString** authToken, NSString** ct0);
void BHTInvalidateWebCredentials(NSString* userID, NSURLRequest* request);
void BHTUpdateCreateTweetQueryID(NSString* queryID);
NSString* BHTCreateTweetPath(void);
NSString* BHTCreateNoteTweetPath(void);

void BHTRefreshWebCookiesViaWebView(void);
void BHTSeedWebSessionCookies(WKHTTPCookieStore* store,
                              NSDictionary<NSString*, NSString*>* pairs,
                              void (^done)(void));
NSString* BHTTransactionIDForRequest(NSURLRequest* request);
