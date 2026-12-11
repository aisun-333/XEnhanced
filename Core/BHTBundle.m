//
//  BHTBundle.m（XEnhanced 用 shim）
//  NeoFreeBird
//
//  XEnhanced に組み込んだ WebLogin 仕組み向けの互換 shim。
//  元の BHTBundle は BHTwitter.bundle から文字列とファイルを解決する。
//  XEnhanced にはその bundle がないため、この shim は同じインターフェースを保ち：
//    - localizedStringForKey: 仕組みが求める唯一のキー
//      （@"LOG_IN_TITLE"）には日本語文字列を返し、それ以外のキーはそのまま返し、
//      元の value:key フォールバックに合わせる。
//    - pathForFile: 次の順で探す。
//        1. XEnhanced dylib が読み込まれたフォルダ（およびその中の
//           BHTwitter.bundle）、
//        2. アプリ bundle（ルーズなリソース、次にその中の BHTwitter.bundle）、
//        3. 旧 NeoFreeBird の場所
//           /Library/Application Support/BHT/BHTwitter.bundle と
//           /var/jb/Library/Application Support/BHT/BHTwitter.bundle。
//      ファイルがどこにもなければ、元のとおり nil を返す。
//

#import "BHTBundle.h"
#import <dlfcn.h>

// XEnhanced dylib イメージ内にアドレスがあるアンカー。これにより dladdr が
// dylib が読み込まれたフォルダを特定できる。
static void BHTBundleDylibAnchor(void) {
}

@interface BHTBundle ()
@property (nonatomic, strong) NSBundle* mainBundle;
@end

@implementation BHTBundle
+ (instancetype)sharedBundle {
    static BHTBundle* sharedBundle = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedBundle = [[self alloc] init];
        sharedBundle.mainBundle = [NSBundle mainBundle];
    });
    return sharedBundle;
}

- (NSString*)localizedStringForKey:(NSString*)key {
    if ([key isEqualToString:@"LOG_IN_TITLE"]) {
        return @"ログイン";
    }
    return key;
}

// WebLogin 仕組みでは使われない。元の BHTBundle とのインターフェース
// 互換のために残す。キー自体にフォールバックする。
- (NSString*)localizedTwitterStringForKey:(NSString*)key {
    static NSBundle* twitterBundle = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        NSString* path =
            [[NSBundle mainBundle] pathForResource:@"Localization_Localization"
                                            ofType:@"bundle"];
        twitterBundle =
            path ? [NSBundle bundleWithPath:path] : [NSBundle mainBundle];
    });
    return [twitterBundle localizedStringForKey:key value:key table:nil];
}

- (NSURL*)pathForFile:(NSString*)fileName {
    if (fileName.length == 0) {
        return nil;
    }
    NSFileManager* fileManager = [NSFileManager defaultManager];
    NSMutableArray<NSString*>* candidates = [NSMutableArray array];

    // 1. XEnhanced dylib と同じフォルダ（ルーズなファイル、次に BHTwitter.bundle）。
    Dl_info info;
    if (dladdr((const void*)BHTBundleDylibAnchor, &info) && info.dli_fname) {
        NSString* dylibFolder =
            [[NSString stringWithUTF8String:info.dli_fname] stringByDeletingLastPathComponent];
        if (dylibFolder.length) {
            [candidates addObject:[dylibFolder stringByAppendingPathComponent:fileName]];
            [candidates addObject:[[dylibFolder stringByAppendingPathComponent:@"BHTwitter.bundle"]
                                      stringByAppendingPathComponent:fileName]];
        }
    }

    // 2. アプリ bundle（ルーズなリソース、次にその中の BHTwitter.bundle、次に
    // リソース規則なしでコピーされたファイル向けの bundle ルート）。
    NSString* resource = [[NSBundle mainBundle] pathForResource:fileName ofType:nil];
    if (resource) {
        [candidates addObject:resource];
    }
    NSString* bundleResource = [[NSBundle mainBundle] pathForResource:@"BHTwitter" ofType:@"bundle"];
    if (bundleResource) {
        [candidates addObject:[bundleResource stringByAppendingPathComponent:fileName]];
    }
    [candidates addObject:[[[NSBundle mainBundle] bundlePath]
                               stringByAppendingPathComponent:fileName]];

    // 3. 旧 NeoFreeBird の場所。
    [candidates addObject:[@"/Library/Application Support/BHT/BHTwitter.bundle"
                              stringByAppendingPathComponent:fileName]];
    [candidates addObject:[@"/var/jb/Library/Application Support/BHT/BHTwitter.bundle"
                              stringByAppendingPathComponent:fileName]];

    for (NSString* path in candidates) {
        if ([fileManager fileExistsAtPath:path]) {
            return [NSURL fileURLWithPath:path];
        }
    }
    return nil;
}
@end
