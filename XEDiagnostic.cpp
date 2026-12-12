#include "XEnhanced.h"
#include <cstdio>
#if defined(__APPLE__)
#include <CoreFoundation/CoreFoundation.h>
#include <SystemConfiguration/SystemConfiguration.h>
#include <syslog.h>
#include <netinet/in.h>
#include <TargetConditionals.h>
#endif

extern "C" const char *XEVersion(void) { return "1.0.1"; }

extern "C" int XENetworkReachability(void) {
#if defined(__APPLE__)
    sockaddr_in addr{};
    addr.sin_len = sizeof(addr);
    addr.sin_family = AF_INET;
    SCNetworkReachabilityRef ref = SCNetworkReachabilityCreateWithAddress(
        kCFAllocatorDefault, reinterpret_cast<const sockaddr *>(&addr));
    if (!ref) return -1;
    SCNetworkReachabilityFlags flags = 0;
    Boolean ok = SCNetworkReachabilityGetFlags(ref, &flags);
    CFRelease(ref);
    if (!ok) return -1;
    return ((flags & kSCNetworkReachabilityFlagsReachable) &&
            !(flags & kSCNetworkReachabilityFlagsConnectionRequired)) ? 1 : 0;
#else
    return -1;
#endif
}

#if defined(__APPLE__) && TARGET_OS_IOS
// ネットワーク、swizzling、Cookie、認証、全アプリ設定は扱わない。
// dyld がこのイメージを読み込んだことを確認するための、ローカルのシステムログマーカーのみ。
__attribute__((constructor)) static void XEOnLoad(void) {
    syslog(LOG_NOTICE, "[XEnhanced] %s loaded; UI extension installs separately", XEVersion());
}
#endif
