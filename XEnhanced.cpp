#include "XEnhanced.h"
#include <algorithm>
#include <cmath>
#include <cstring>
#include <regex>
#include <string>
#include <string_view>

namespace {
std::string lower(std::string s) {
    for (char &c : s) if (c >= 'A' && c <= 'Z') c += 'a' - 'A';
    return s;
}
int hex(char c) {
    if (c >= '0' && c <= '9') return c - '0';
    if (c >= 'a' && c <= 'f') return c - 'a' + 10;
    if (c >= 'A' && c <= 'F') return c - 'A' + 10;
    return -1;
}
std::string decodeKey(std::string_view s) {
    std::string out;
    for (size_t i = 0; i < s.size(); ++i) {
        if (s[i] == '%' && i + 2 < s.size()) {
            int a = hex(s[i+1]), b = hex(s[i+2]);
            if (a >= 0 && b >= 0) { out += static_cast<char>(a*16+b); i+=2; continue; }
        }
        out += s[i];
    }
    return lower(out);
}
bool tracking(std::string_view field) {
    auto k = decodeKey(field.substr(0, field.find('=')));
    return k == "a" || k == "s" || k == "t" || k == "ref_src" || k == "ref_url" ||
           k == "twclid" || k.rfind("utm_", 0) == 0;
}
std::string convert(std::string s, std::string dst, bool clean) {
    static const std::regex url(R"(^(https?://)([^/?#]+)(/(?:[A-Za-z0-9_]+/status|i/web/status)/[0-9]+/?)(\?[^#]*)?(#.*)?$)", std::regex::icase);
    std::smatch m;
    if (!std::regex_match(s,m,url)) return s;
    auto h = lower(m[2].str());
    if (h != "x.com" && h != "www.x.com" && h != "twitter.com" &&
        h != "www.twitter.com" && h != "mobile.twitter.com" && h != "mobile.x.com" &&
        h != "fixupx.com" && h != "fxtwitter.com" && h != "vxtwitter.com") return s;
    // Swift プロトタイプと同様に、パスの大文字小文字を正確に一致させる。
    static const std::regex path(R"(^/(?:[A-Za-z0-9_]+/status|i/web/status)/[0-9]+/?$)");
    if (!std::regex_match(m[3].str(),path)) return s;
    if (dst != "original" && dst != "x.com" && dst != "fixupx.com" &&
        dst != "fxtwitter.com" && dst != "vxtwitter.com") return s;
    std::string q = m[4].str();
    if (clean && !q.empty()) {
        std::string kept;
        bool any = false;
        std::string_view query(q.data()+1,q.size()-1);
        size_t start=0;
        while (start <= query.size()) {
            size_t end=query.find('&',start);
            auto field=query.substr(start,end==std::string_view::npos?end:end-start);
            if (!tracking(field)) {
                if (any) kept += '&';
                kept += field;
                any=true;
            }
            if (end==std::string_view::npos) break;
            start=end+1;
        }
        q = any ? "?" + kept : "";
    }
    return m[1].str() + (dst=="original"?m[2].str():dst) + m[3].str() + q + m[5].str();
}
}
extern "C" size_t XEConvertLink(const char *input, const char *destination,
                               int remove_tracking, char *output, size_t capacity) {
    if (!input) return 0;
    try {
        auto result = convert(input,destination?destination:"original",remove_tracking!=0);
        size_t needed=result.size()+1;
        if (output && capacity>=needed) std::memcpy(output,result.c_str(),needed);
        return needed;
    } catch (...) { return 0; }
}
extern "C" XEColumnLayout XECalculateColumns(double width, int detail_visible) {
    if (!std::isfinite(width) || width<=0) return {0,0,0};
    if (width<600) return {0,width,0};
    if (width<800 || !detail_visible) return {80,width-80,0};
    double sidebar=80.;
    double detail=std::clamp(width*.28,300.,340.);
    return {sidebar,width-sidebar-detail,detail};
}

extern "C" double XECalculateRightWidth(double available, double custom, int preference, int collapsed) {
    constexpr double minCenter = 400.0;
    constexpr double minRight = 200.0;
    if (!std::isfinite(available) || available < minCenter + minRight) return 0;
    if (collapsed) return 44;
    const double room = available - minCenter;
    if (std::isfinite(custom) && custom > 0) {
        return std::min(room, std::clamp(std::round(custom), minRight, 1200.0));
    }
    const double fraction = preference == 0 ? 0.27 : preference == 2 ? 0.37 : 0.32;
    const double maximum = preference == 0 ? 280.0 : preference == 2 ? 400.0 : 340.0;
    const double minimum = preference == 0 ? minRight : std::clamp(minRight + (available - 680.0) * 0.5, minRight, 260.0);
    return std::min(room, std::clamp(std::floor(available * fraction), minimum, maximum));
}
