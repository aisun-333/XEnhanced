//
//  XEWebLoginHooks.m
//  XEnhanced — WebLogin 連携（フック登録）
//
//  このファイルは、NeoFreeBird v7.4.0 では Logos（.x ファイル）で書かれ、
//  XEnhanced の通常の Xcode ビルドではコンパイルできないフックを、
//  XEnhanced 方式で登録するものである。以下の各フックは
//  XEInstallWebLoginHooks() が入れる method_setImplementation による swizzle で、
//  XEStart（XEAccessoryPanel.m）がこれを呼ぶ。各フックの本体は
//  Logos 原本を1行ずつ変換したもの：条件も、呼び出し順も、
//  引数も同じ。異なるのはフックの仕組みだけである
//  （%orig -> 保存した元の IMP、%hook -> swizzle 登録）。
//
//  変換元：
//    - src/Hooks/WebCreateTweet/WebCreateTweet.x（全フック）
//    - src/Hooks/FeatureSwitches/FeatureSwitches.x、「ログイン画面を
//      上書きする」節のみ：
//        T1AccountsViewController の -private_startLoginFlow と
//        -private_startLoginFlowWithSender: は、ネイティブのログインフローの代わりに
//        WebLogin を表示し、T1HostViewController の
//        -makeOnboardingViewControllerWithCompletion: は WebLogin のルート
//        navigation controller を completion block に渡す。XEAccessoryPanel.m の
//        設定項目と合わせ、すべてのログイン入口
//        （ネイティブのアカウント画面、初回起動時のオンボーディング、XEnhanced
//        の設定）で WebLogin が開くようになる。
//    - src/Hooks/AppLifecycle/AppLifecycle.x：次だけを引き継ぐ。
//      T1AppDelegate の -applicationDidBecomeActive: 内の
//      prewarmWebCookiesIfNeeded() 呼び出し（元の実装の後、
//      原本と同じ位置）。元のそのメソッド内の他の文
//      （テーマ、南京錠、キャッシュ）は他の NeoFreeBird
//      機能に属し、WebLogin の仕組みの一部では
//      ない。
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <WebKit/WebKit.h>
#import <objc/runtime.h>
#import "WebLogin/WebLoginViewController.h"
#import "Hooks/WebCreateTweet/WebCreateTweet.h"

// XEAccessoryPanel.m の XEReplace と同じ置換方針：継承のみの場合はメソッドを追加し、
// そうでなければ実装をその場で入れ替える。
// 以前の実装を返す。何も置換されなかった場合は NULL を返す。
static IMP XEWebLoginReplace(Class c, SEL s, IMP imp) {
    Method m = class_getInstanceMethod(c, s);
    if (!m) return NULL;
    IMP old = method_getImplementation(m);
    if (old == imp) return NULL;
    if (!class_addMethod(c, s, imp, method_getTypeEncoding(m))) {
        method_setImplementation(class_getInstanceMethod(c, s), imp);
    }
    return old;
}

#pragma mark - WebCreateTweet.x: T1WebViewController

static id (*XEOrigT1Init)(id, SEL, NSURL*, id, BOOL, BOOL, id, id, id);
static id XEWebT1Init(id self, SEL cmd, NSURL* rootURL, id account, BOOL shouldAuthenticate,
                      BOOL shouldPresentAsNativePage, id sourceStatus, id scribeComponent,
                      id scribeParameters) {
    NSDictionary* session = shouldAuthenticate ? BHTCachedWebSessionForAccount(account) : nil;
    if (!session) {
        return XEOrigT1Init(self, cmd, rootURL, account, shouldAuthenticate,
                            shouldPresentAsNativePage, sourceStatus, scribeComponent,
                            scribeParameters);
    }

    self = XEOrigT1Init(self, cmd, rootURL, account, NO, shouldPresentAsNativePage, sourceStatus,
                        scribeComponent, scribeParameters);
    if (self) {
        BHTRememberWebViewSession(self, session);
    }
    return self;
}

static void (*XEOrigT1SharedInit)(id, SEL, id, id, id, id, id);
static void XEWebT1SharedInit(id self, SEL cmd, id rootURL, id account, id sourceStatus,
                              id scribeComponent, id scribeParameters) {
    XEOrigT1SharedInit(self, cmd, rootURL, account, sourceStatus, scribeComponent, scribeParameters);
    BHTCaptureWebViewSession(self, account);
}

static id (*XEOrigT1UpdateConfiguration)(id, SEL, id);
static id XEWebT1UpdateConfiguration(id self, SEL cmd, id configuration) {
    id result = XEOrigT1UpdateConfiguration(self, cmd, configuration);
    BHTSeedCookieLoginConfiguration(self, configuration, result);
    return result;
}

static id (*XEOrigPreloadedUpdateConfiguration)(id, SEL, id);
static id XEWebPreloadedUpdateConfiguration(id self, SEL cmd, id configuration) {
    id result = XEOrigPreloadedUpdateConfiguration(self, cmd, configuration);
    BHTSeedCookieLoginConfiguration(self, configuration, result);
    return result;
}

#pragma mark - WebCreateTweet.x: WKWebView

static WKNavigation* (*XEOrigWKLoadRequest)(WKWebView*, SEL, NSURLRequest*);
static WKNavigation* XEWebWKLoadRequest(WKWebView* self, SEL cmd, NSURLRequest* request) {
    NSURLRequest* effective = BHTPrepareCookieLoginLoad(self, request);
    return effective ? XEOrigWKLoadRequest(self, cmd, effective) : nil;
}

#pragma mark - WebCreateTweet.x: NSURLSessionTask

static void (*XEOrigTaskResume)(NSURLSessionTask*, SEL);
static void XEWebTaskResume(NSURLSessionTask* self, SEL cmd) {
    BHTPrepareWebTaskForResume(self);
    XEOrigTaskResume(self, cmd);
}

#pragma mark - WebCreateTweet.x: NSURLSession

static NSURLSessionDataTask* (*XEOrigDataTask)(NSURLSession*, SEL, NSURLRequest*);
static NSURLSessionDataTask* XEWebDataTask(NSURLSession* self, SEL cmd, NSURLRequest* request) {
    NSMutableURLRequest* outgoing = BHTWebRequestFromNativeSend(request);
    NSURLSessionDataTask* task = XEOrigDataTask(self, cmd, outgoing ?: request);
    BHTWatchCreateTweetTask(task, outgoing);
    return task;
}

static NSURLSessionDataTask* (*XEOrigDataTaskCompletion)(
    NSURLSession*, SEL, NSURLRequest*, void (^)(NSData*, NSURLResponse*, NSError*));
static NSURLSessionDataTask* XEWebDataTaskCompletion(
    NSURLSession* self, SEL cmd, NSURLRequest* request,
    void (^completionHandler)(NSData*, NSURLResponse*, NSError*)) {
    NSMutableURLRequest* outgoing = BHTWebRequestFromNativeSend(request);
    NSURLSessionDataTask* task = XEOrigDataTaskCompletion(self, cmd, outgoing ?: request,
                                                          completionHandler);
    BHTWatchCreateTweetTask(task, outgoing);
    return task;
}

static NSURLSessionDataTask* (*XEOrigDataTaskDelegate)(NSURLSession*, SEL, NSURLRequest*, id);
static NSURLSessionDataTask* XEWebDataTaskDelegate(NSURLSession* self, SEL cmd,
                                                   NSURLRequest* request, id delegate) {
    NSMutableURLRequest* outgoing = BHTWebRequestFromNativeSend(request);
    NSURLSessionDataTask* task = XEOrigDataTaskDelegate(self, cmd, outgoing ?: request, delegate);
    BHTWatchCreateTweetTask(task, outgoing);
    return task;
}

static NSURLSessionDataTask* (*XEOrigDataTaskDelegateQueue)(NSURLSession*, SEL, NSURLRequest*, id,
                                                            NSOperationQueue*);
static NSURLSessionDataTask* XEWebDataTaskDelegateQueue(NSURLSession* self, SEL cmd,
                                                        NSURLRequest* request, id delegate,
                                                        NSOperationQueue* delegateQueue) {
    NSMutableURLRequest* outgoing = BHTWebRequestFromNativeSend(request);
    NSURLSessionDataTask* task =
        XEOrigDataTaskDelegateQueue(self, cmd, outgoing ?: request, delegate, delegateQueue);
    BHTWatchCreateTweetTask(task, outgoing);
    return task;
}

static NSURLSessionUploadTask* (*XEOrigUploadTaskData)(NSURLSession*, SEL, NSURLRequest*, NSData*);
static NSURLSessionUploadTask* XEWebUploadTaskData(NSURLSession* self, SEL cmd,
                                                   NSURLRequest* request, NSData* bodyData) {
    NSMutableURLRequest* outgoing = BHTWebRequestFromNativeSend(request);
    NSURLSessionUploadTask* task = XEOrigUploadTaskData(self, cmd, outgoing ?: request, bodyData);
    BHTWatchCreateTweetTask(task, outgoing);
    return task;
}

static NSURLSessionUploadTask* (*XEOrigUploadTaskFile)(NSURLSession*, SEL, NSURLRequest*, NSURL*);
static NSURLSessionUploadTask* XEWebUploadTaskFile(NSURLSession* self, SEL cmd,
                                                   NSURLRequest* request, NSURL* fileURL) {
    NSMutableURLRequest* outgoing = BHTWebRequestFromNativeSend(request);
    NSURLSessionUploadTask* task = XEOrigUploadTaskFile(self, cmd, outgoing ?: request, fileURL);
    BHTWatchCreateTweetTask(task, outgoing);
    return task;
}

static NSURLSessionUploadTask* (*XEOrigUploadTaskStreamed)(NSURLSession*, SEL, NSURLRequest*);
static NSURLSessionUploadTask* XEWebUploadTaskStreamed(NSURLSession* self, SEL cmd,
                                                       NSURLRequest* request) {
    NSMutableURLRequest* outgoing = BHTWebRequestFromNativeSend(request);
    NSURLSessionUploadTask* task = XEOrigUploadTaskStreamed(self, cmd, outgoing ?: request);
    BHTWatchCreateTweetTask(task, outgoing);
    return task;
}

#pragma mark - FeatureSwitches.x: login screens

// Logos 原本は %orig を呼ばない：ネイティブのログインフローの開始は
// WebLogin の表示に完全に置き換えられる。
static void XEWebStartLoginFlow(id self, SEL cmd) {
    (void)cmd;
    [WebLoginViewController presentLoginFrom:(UIViewController*)self];
}

static void XEWebStartLoginFlowWithSender(id self, SEL cmd, id sender) {
    (void)cmd;
    (void)sender;
    [WebLoginViewController presentLoginFrom:(UIViewController*)self];
}

static void (*XEOrigMakeOnboarding)(id, SEL, void (^)(id));
static void XEWebMakeOnboarding(id self, SEL cmd, void (^completion)(id)) {
    if (completion == nil) {
        XEOrigMakeOnboarding(self, cmd, completion);
        return;
    }
    completion([WebLoginViewController loginRootNavigationController]);
}

#pragma mark - AppLifecycle.x: prewarm on becoming active

static void (*XEOrigDidBecomeActive)(id, SEL, UIApplication*);
static void XEWebDidBecomeActive(id self, SEL cmd, UIApplication* application) {
    XEOrigDidBecomeActive(self, cmd, application);
    prewarmWebCookiesIfNeeded();
}

#pragma mark - Registration

void XEInstallWebLoginHooks(void) {
    Class t1WebViewController = NSClassFromString(@"T1WebViewController");
    if (t1WebViewController) {
        if (!XEOrigT1Init) {
            XEOrigT1Init = (__typeof__(XEOrigT1Init))XEWebLoginReplace(
                t1WebViewController,
                @selector(initWithRootURL:account:shouldAuthenticate:shouldPresentAsNativePage:
                                     sourceStatus:scribeComponent:scribeParameters:),
                (IMP)XEWebT1Init);
        }
        if (!XEOrigT1SharedInit) {
            XEOrigT1SharedInit = (__typeof__(XEOrigT1SharedInit))XEWebLoginReplace(
                t1WebViewController,
                NSSelectorFromString(
                    @"_t1_sharedInitWithRootURL:account:sourceStatus:scribeComponent:scribeParameters:"),
                (IMP)XEWebT1SharedInit);
        }
        if (!XEOrigT1UpdateConfiguration) {
            XEOrigT1UpdateConfiguration = (__typeof__(XEOrigT1UpdateConfiguration))XEWebLoginReplace(
                t1WebViewController, @selector(updateConfiguration:), (IMP)XEWebT1UpdateConfiguration);
        }
    }

    Class preloaded = NSClassFromString(@"_TtC14T1TwitterSwift26PreloadedWebviewController");
    if (preloaded && !XEOrigPreloadedUpdateConfiguration) {
        XEOrigPreloadedUpdateConfiguration =
            (__typeof__(XEOrigPreloadedUpdateConfiguration))XEWebLoginReplace(
                preloaded, @selector(updateConfiguration:), (IMP)XEWebPreloadedUpdateConfiguration);
    }

    if (!XEOrigWKLoadRequest) {
        XEOrigWKLoadRequest = (__typeof__(XEOrigWKLoadRequest))XEWebLoginReplace(
            [WKWebView class], @selector(loadRequest:), (IMP)XEWebWKLoadRequest);
    }

    if (!XEOrigTaskResume) {
        XEOrigTaskResume = (__typeof__(XEOrigTaskResume))XEWebLoginReplace(
            [NSURLSessionTask class], @selector(resume), (IMP)XEWebTaskResume);
    }

    Class urlSession = [NSURLSession class];
    if (!XEOrigDataTask) {
        XEOrigDataTask = (__typeof__(XEOrigDataTask))XEWebLoginReplace(
            urlSession, @selector(dataTaskWithRequest:), (IMP)XEWebDataTask);
    }
    if (!XEOrigDataTaskCompletion) {
        XEOrigDataTaskCompletion = (__typeof__(XEOrigDataTaskCompletion))XEWebLoginReplace(
            urlSession, @selector(dataTaskWithRequest:completionHandler:),
            (IMP)XEWebDataTaskCompletion);
    }
    if (!XEOrigDataTaskDelegate) {
        XEOrigDataTaskDelegate = (__typeof__(XEOrigDataTaskDelegate))XEWebLoginReplace(
            urlSession, @selector(dataTaskWithRequest:delegate:), (IMP)XEWebDataTaskDelegate);
    }
    if (!XEOrigDataTaskDelegateQueue) {
        XEOrigDataTaskDelegateQueue = (__typeof__(XEOrigDataTaskDelegateQueue))XEWebLoginReplace(
            urlSession, @selector(dataTaskWithRequest:delegate:delegateQueue:),
            (IMP)XEWebDataTaskDelegateQueue);
    }
    if (!XEOrigUploadTaskData) {
        XEOrigUploadTaskData = (__typeof__(XEOrigUploadTaskData))XEWebLoginReplace(
            urlSession, @selector(uploadTaskWithRequest:fromData:), (IMP)XEWebUploadTaskData);
    }
    if (!XEOrigUploadTaskFile) {
        XEOrigUploadTaskFile = (__typeof__(XEOrigUploadTaskFile))XEWebLoginReplace(
            urlSession, @selector(uploadTaskWithRequest:fromFile:), (IMP)XEWebUploadTaskFile);
    }
    if (!XEOrigUploadTaskStreamed) {
        XEOrigUploadTaskStreamed = (__typeof__(XEOrigUploadTaskStreamed))XEWebLoginReplace(
            urlSession, @selector(uploadTaskWithStreamedRequest:), (IMP)XEWebUploadTaskStreamed);
    }

    Class accounts = NSClassFromString(@"T1AccountsViewController");
    if (accounts) {
        XEWebLoginReplace(accounts, NSSelectorFromString(@"private_startLoginFlow"),
                          (IMP)XEWebStartLoginFlow);
        XEWebLoginReplace(accounts, NSSelectorFromString(@"private_startLoginFlowWithSender:"),
                          (IMP)XEWebStartLoginFlowWithSender);
    }

    Class host = NSClassFromString(@"T1HostViewController");
    if (host && !XEOrigMakeOnboarding) {
        XEOrigMakeOnboarding = (__typeof__(XEOrigMakeOnboarding))XEWebLoginReplace(
            host, NSSelectorFromString(@"makeOnboardingViewControllerWithCompletion:"),
            (IMP)XEWebMakeOnboarding);
    }

    Class appDelegate = NSClassFromString(@"T1AppDelegate");
    if (appDelegate && !XEOrigDidBecomeActive) {
        XEOrigDidBecomeActive = (__typeof__(XEOrigDidBecomeActive))XEWebLoginReplace(
            appDelegate, @selector(applicationDidBecomeActive:), (IMP)XEWebDidBecomeActive);
    }
}
