#pragma once
#include <stddef.h>
#ifdef __cplusplus
extern "C" {
#endif
typedef struct { double sidebar, timeline, detail; } XEColumnLayout;
// destination: original、x.com、fixupx.com、fxtwitter.com、vxtwitter.com。
// NUL を含む必要なバッファサイズを返す。容量不足の場合は書き込まない。
size_t XEConvertLink(const char *input, const char *destination, int remove_tracking,
                     char *output, size_t capacity);
XEColumnLayout XECalculateColumns(double width, int detail_visible);
// available はサイドバーの右側の幅（ポイント単位）。
double XECalculateRightWidth(double available, double custom, int preference, int collapsed);
#ifdef __cplusplus
}
#endif

#ifdef __cplusplus
extern "C" {
#endif
const char *XEVersion(void);
// 1: デフォルト経路に到達できる可能性あり、0: すぐには到達できない、-1: 利用不可。
// これはサーバー、DNS、認証の確認ではない。この API はパケットを送信しない。
int XENetworkReachability(void);
#ifdef __cplusplus
}
#endif
