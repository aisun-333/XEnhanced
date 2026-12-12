#import <UIKit/UIKit.h>
#import <AVFoundation/AVFoundation.h>
#import <AVKit/AVKit.h>
#import <Photos/Photos.h>
#import <SafariServices/SafariServices.h>
#import <objc/runtime.h>
#import <CoreGraphics/CoreGraphics.h>
#import <QuartzCore/QuartzCore.h>
#import <CoreFoundation/CoreFoundation.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>
#import "XEnhanced.h"
#import "WebLogin/WebLoginViewController.h"
#include <math.h>
#include <float.h>
#include <string.h>
#include <stdint.h>
#include <stddef.h>

static NSString * const XEDestinationKey = @"XEnhanced.LinkDestination";
static NSString * const XECleanKey = @"XEnhanced.RemoveTracking";
static NSString * const XELayoutKey = @"XEnhanced.DesktopLayout";
static NSString * const XEVideoQualityKey = @"XEnhanced.VideoQuality";
static NSString * const XERightSizeKey = @"XEnhanced.RightSize";
static NSString * const XERightCustomWidthKey = @"XEnhanced.RightCustomWidth";
static const CGFloat XEMaxCustomRightWidth = 1200.0;
static NSString * const XELeftWidthKey = @"XEnhanced.LeftSidebarWidth";
static const CGFloat XEMinLeftWidth = 60.0;
static const CGFloat XEMaxLeftWidth = 140.0;
static NSString * const XEVideoEnabledKey = @"XEnhanced.VideoSaveEnabled";
static NSString * const XEImageEnabledKey = @"XEnhanced.ImageSaveEnabled";
static NSString * const XEHidePromotedKey = @"XEnhanced.HidePromoted";
static NSString * const XEThemeKey = @"XEnhanced.Theme";
static NSString * const XEAccentKey = @"XEnhanced.Accent";
static NSString * const XENavOrderKey = @"XEnhanced.NavOrder";
static NSString * const XENavHiddenKey = @"XEnhanced.NavHidden";
static NSString * const XEPiPKey=@"XEnhanced.PiP";
static NSString * const XECompactKey=@"XEnhanced.CompactTimeline";
static NSString * const XEFontKey=@"XEnhanced.TimelineFontPercent";
static NSString * const XERegularFontKey=@"XEnhanced.RegularFontName";
static NSString * const XEBoldFontKey=@"XEnhanced.BoldFontName";
static NSString * const XEPlayerRateKey=@"XEnhanced.PlayerRate";
static NSString * const XENativeVideoRateKey=@"XEnhanced.NativeVideoRate";
static NSString * const XELegacyClassicAppearanceKey=@"XEnhanced.ClassicAppearance";
static NSString * const XELegacyGlassSettingsKey=@"XEnhanced.GlassSettings";
static NSString * const XECustomThemeKey=@"XEnhanced.CustomTheme";
static NSString * const XECardKey=@"XEnhanced.PostImage";
static NSString * const XESplitEnabledKey=@"XEnhanced.SplitViewEnabled";
static NSString * const XECollapseKey=@"XEnhanced.RightCollapsed";
static NSString * const XEIndicatorKey=@"XEnhanced.ShowScrollIndicator";
static NSString * const XEHideViewsKey=@"XEnhanced.HideInlineViews";
static NSString * const XEHideBookmarkKey=@"XEnhanced.HideInlineBookmark";
static NSString * const XEHideDownvoteKey=@"XEnhanced.HideInlineDownvote";
static NSString * const XEHideComposeKey=@"XEnhanced.HideFloatingCompose";
static NSString * const XEHideSpacesKey=@"XEnhanced.HideSpacesSection";
static NSString * const XEHideGrokKey=@"XEnhanced.HideVisibleGrok";
static NSString * const XEHideSuggestionsKey=@"XEnhanced.HideVisibleSuggestions";
static NSString * const XEHideTrendsKey=@"XEnhanced.HideTrendsSidebar";
static NSString * const XERefreshSoundKey=@"XEnhanced.ManualRefreshSound";
static NSString * const XECopyProfileKey=@"XEnhanced.CopyProfileURL";
static NSString * const XECopyTextKey=@"XEnhanced.CopyPostText";
static NSString * const XESafariPostKey=@"XEnhanced.SafariPost";
static NSString * const XEPhotoDirectKey=@"XEnhanced.DirectPhotoSave";
static NSString * const XECopyProfileDetailsKey=@"XEnhanced.CopyProfileDetails";
static NSString * const XEExactProfileCountsKey=@"XEnhanced.ExactProfileCounts";
static NSString * const XEHidePremiumOfferKey=@"XEnhanced.HidePremiumOffer";
static NSString * const XEPlayerEnabledKey=@"XEnhanced.DedicatedPlayer";
static NSString * const XEPlayerResumeKey=@"XEnhanced.PlayerResume";
static NSString * const XEPlayerFillKey=@"XEnhanced.PlayerFill";
static NSString * const XEPlayerHighestKey=@"XEnhanced.PlayerHighest";
static NSString * const XEPlayerNoCaptionsKey=@"XEnhanced.PlayerNoCaptions";
static NSArray<NSString *> *XEColorKeys(void) { return @[@"XEnhanced.BackgroundRGB",@"XEnhanced.TextRGB",@"XEnhanced.SeparatorRGB"]; }
static NSArray<NSNumber *> *XEPlayerRates(void) { return @[@0.5,@0.75,@1,@1.25,@1.5,@2]; }
static NSArray<NSArray<NSString *> *> *XEFeatureRows(NSInteger section) {
    switch (section) {
        case 20: return @[
            @[XEIndicatorKey,@"縦スクロールバーを表示"],
            @[XEHideViewsKey,@"閲覧数ボタンを非表示"],
            @[XEHideBookmarkKey,@"ブックマークボタンを非表示"],
            @[XEHideDownvoteKey,@"低評価ボタンを非表示"],
            @[XEHideComposeKey,@"フローティング投稿ボタンを非表示"],
            @[XEHideSpacesKey,@"スペース欄を非表示"],
            @[XEHideGrokKey,@"Grokボタンを非表示"],
            @[XEHideSuggestionsKey,@"おすすめユーザー欄を非表示"],
            @[XEHideTrendsKey,@"トレンド欄を非表示"],
            @[XERefreshSoundKey,@"手動更新時の効果音"]
        ];
        case 21: return @[
            @[XECopyProfileKey,@"投稿者のプロフィールURLをコピー"],
            @[XESafariPostKey,@"ポストをWebで開く"]
        ];
        case 22: return @[
            @[XECopyProfileDetailsKey,@"プロフィール情報のコピーメニュー"],
            @[XEExactProfileCountsKey,@"件数を省略せず表示"],
            @[XEHidePremiumOfferKey,@"加入案内を非表示"]
        ];
        case 23: return @[
            @[XEPlayerEnabledKey,@"専用プレイヤーを表示"],
            @[XENativeVideoRateKey,@"X標準プレイヤーにも再生速度を適用"],
            @[XEPlayerResumeKey,@"再生位置を復元"],
            @[XEPlayerFillKey,@"小窓内で映像を拡大"],
            @[XEPlayerHighestKey,@"最高画質を優先"],
            @[XEPlayerNoCaptionsKey,@"選択式字幕をオフ"]
        ];
        case 25: return @[@[XEPhotoDirectKey,@"写真アプリへ直接保存"]];
        case 29: return @[@[XECopyTextKey,@"ポスト本文をコピー"]];
        default: return @[];
    }
}
static NSArray<NSString *> *XEFeatureBoolKeys(void) {
    NSMutableArray<NSString *> *keys=[NSMutableArray new];
    for (NSNumber *section in @[@20,@21,@22,@23,@25,@29])
        for (NSArray<NSString *> *row in XEFeatureRows(section.integerValue)) [keys addObject:row[0]];
    return keys.copy;
}
static NSArray<NSString *> *XEExtraBoolKeys(void) {
    return [@[XEPiPKey,XECompactKey,XECustomThemeKey,XECardKey,XECollapseKey,XESplitEnabledKey] arrayByAddingObjectsFromArray:XEFeatureBoolKeys()];
}
static const CGFloat XEMinDesktopWidth = 680.0;
static const CGFloat XEMinCenterWidth = 400.0;
static const CGFloat XEMinRightWidth = 200.0;
static NSArray<NSNumber *> *XEVideoQualityValues(void) {
    return @[@0, @1080, @720, @480, @360, @(-1)];
}
static NSArray<NSString *> *XEVideoQualityNames(void) {
    return @[@"最高画質", @"1080p以下", @"720p以下", @"480p以下", @"360p以下", @"最低画質"];
}

static NSString *XELayoutStatus = @"レイアウトフック未実行";
static NSUInteger XESplitPasses = 0;
static BOOL XESplitInstalled = NO;
static BOOL XETabInstalled = NO;
static NSString *XEPhoneNavStatus = @"未検出";
static void XEStatus(NSString *value) {
    if (![XELayoutStatus isEqualToString:value]) {
        XELayoutStatus = [value copy];
        NSLog(@"[XEnhanced] %@", value);
    }
}
static NSUserDefaults *XEPrefs(void) {
    return NSUserDefaults.standardUserDefaults;
}
static const NSUInteger XEMediaLimit = 20;
static NSString * const XEAvatarSizeKey = @"XEnhanced.TimelineAvatarSize";
// Explicit opt-in: existing stored sizes must not override a native avatar by default.
static NSString * const XEAvatarCustomEnabledKey = @"XEnhanced.TimelineAvatarCustomEnabled";
static BOOL XEAvatarEnabled(void) {
    return [XEPrefs() boolForKey:XEAvatarCustomEnabledKey];
}
static NSInteger XEAvatarSize(void) {
    NSNumber *n=[XEPrefs() objectForKey:XEAvatarSizeKey];
    return [n isKindOfClass:NSNumber.class] ? MAX(32,MIN(72,n.integerValue)) : 48;
}
static float XEPreferredPlayerRate(void) {
    NSNumber *rate=@([XEPrefs() doubleForKey:XEPlayerRateKey]);
    return [XEPlayerRates() containsObject:rate] ? rate.floatValue : 1;
}
static UIColor *XEColorFromRGB(NSInteger rgb) {
    if (rgb<0 || rgb>0xffffff) return nil;
    return [UIColor colorWithRed:((rgb>>16)&255)/255.0 green:((rgb>>8)&255)/255.0 blue:(rgb&255)/255.0 alpha:1];
}
static NSInteger XERGBFromColor(UIColor *color, UITraitCollection *traits) {
    CGFloat r=0,g=0,b=0,a=0;
    if (![[color resolvedColorWithTraitCollection:traits] getRed:&r green:&g blue:&b alpha:&a] || a<0.98) return -1;
    return ((NSInteger)lround(r*255)<<16)|((NSInteger)lround(g*255)<<8)|(NSInteger)lround(b*255);
}
static NSArray<NSString *> *XEThemeNames(void) { return @[@"X本体に合わせる", @"ライト", @"ダーク", @"ダークブルー（Dim）"]; }
static NSArray<NSString *> *XEAccentNames(void) { return @[@"標準", @"ブルー", @"パープル", @"ピンク", @"グリーン", @"オレンジ"]; }
static NSArray<NSString *> *XENavIDs(void) { return @[@"search",@"notifications",@"messages",@"bookmarks",@"lists",@"communities",@"grok",@"premium",@"spaces",@"jobs"]; }
static NSArray<NSString *> *XENavNames(void) { return @[@"検索",@"通知",@"メッセージ",@"ブックマーク",@"リスト",@"コミュニティ",@"Grok",@"プレミアム",@"スペース",@"求人"]; }
static BOOL XENavArrayValid(id value, BOOL complete) {
    if (![value isKindOfClass:NSArray.class] || [value count]>XENavIDs().count) return NO;
    if (complete && [value count]!=0 && [value count]!=XENavIDs().count) return NO;
    NSMutableSet *seen=[NSMutableSet set];
    for (id item in value) {
        if (![item isKindOfClass:NSString.class] || ![XENavIDs() containsObject:item] || [seen containsObject:item]) return NO;
        [seen addObject:item];
    }
    return YES;
}
static NSArray<NSString *> *XENavOrder(void) {
    NSArray *v=[XEPrefs() arrayForKey:XENavOrderKey];
    return XENavArrayValid(v,YES) && v.count ? v : XENavIDs();
}
static NSArray<NSString *> *XENavHidden(void) {
    NSArray *v=[XEPrefs() arrayForKey:XENavHiddenKey];
    return XENavArrayValid(v,NO) ? v : @[];
}
static BOOL XEHasAccentOverride(void) {
    NSInteger index=[XEPrefs() integerForKey:XEAccentKey];
    return index>0 && index<(NSInteger)XEAccentNames().count;
}
static UIColor *XEAccentColor(void) {
    NSInteger i=[XEPrefs() integerForKey:XEAccentKey];
    NSArray *colors=@[UIColor.labelColor,UIColor.systemBlueColor,UIColor.systemPurpleColor,UIColor.systemPinkColor,UIColor.systemGreenColor,UIColor.systemOrangeColor];
    return i>=0 && i<(NSInteger)colors.count ? colors[i] : UIColor.labelColor;
}
static char XEWindowStyleKey, XEWindowTintKey, XEViewAccentKey, XERailGlyphKey;
// Fixed rail owns its background; generic appearance scans must not compete.
static char XEFixedRailColorOwnerKey;
static NSHashTable<UIView *> *XERecoloredViews;
static BOOL XENativeBlue(UIColor *color, UITraitCollection *traits) {
    if (!color) return NO;
    CGFloat r=0,g=0,b=0,a=0;
    if (![[color resolvedColorWithTraitCollection:traits] getRed:&r green:&g blue:&b alpha:&a] || a<0.98) return NO;
    const int known[][3]={{29,155,240},{0,122,255},{29,161,242},{27,149,224},{10,132,255}};
    for (NSUInteger i=0;i<sizeof(known)/sizeof(known[0]);i++)
        if (fabs(r-known[i][0]/255.0)<0.012 && fabs(g-known[i][1]/255.0)<0.012 && fabs(b-known[i][2]/255.0)<0.012) return YES;
    return NO;
}
static void XEAccentProperty(UIView *view, NSString *key, UIColor *current, UIColor *target, void (^setter)(UIColor *)) {
    NSMutableDictionary *state=objc_getAssociatedObject(view,&XEViewAccentKey);
    NSArray *entry=state[key];
    if (entry && ![current isEqual:entry[1]]) { [state removeObjectForKey:key]; entry=nil; }
    if (!target) {
        if (entry) { setter(entry[0]); [state removeObjectForKey:key]; }
        return;
    }
    if (!entry && !XENativeBlue(current,view.traitCollection)) return;
    UIColor *original=entry ? entry[0] : current;
    if (!state) {
        state=[NSMutableDictionary new];
        objc_setAssociatedObject(view,&XEViewAccentKey,state,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    if (!XERecoloredViews) XERecoloredViews=[NSHashTable weakObjectsHashTable];
    [XERecoloredViews addObject:view];
    state[key]=@[original,target];
    if (![current isEqual:target]) setter(target);
}
static void XEAccentView(UIView *v, UIColor *target) {
    if ([v isKindOfClass:UIImageView.class]) {
        UIImageView *image=(UIImageView *)v;
        if (objc_getAssociatedObject(v,&XERailGlyphKey)) return;
        if (image.image.renderingMode==UIImageRenderingModeAlwaysTemplate || objc_getAssociatedObject(v,&XEViewAccentKey))
            XEAccentProperty(v,@"tint",v.tintColor,target,^(UIColor *c){ v.tintColor=c; });
        return;
    }
    if ([v isKindOfClass:UITextField.class] || [v isKindOfClass:UITextView.class] || [v.layer isKindOfClass:AVPlayerLayer.class]) return;
    if ([v isKindOfClass:UIControl.class] || [v isKindOfClass:UINavigationBar.class] || [v isKindOfClass:UITabBar.class]) {
        // 明示的なネイティブ tint は更新する。継承された tint は window に従う。
        NSDictionary *state=objc_getAssociatedObject(v,&XEViewAccentKey);
        if (state[@"tint"] || ![v.tintColor isEqual:v.superview.tintColor])
            XEAccentProperty(v,@"tint",v.tintColor,target,^(UIColor *c){ v.tintColor=c; });
    }
    if ([v isKindOfClass:UIButton.class]) {
        UIButton *b=(UIButton *)v;
        XEAccentProperty(v,@"title",[b titleColorForState:UIControlStateNormal],target,^(UIColor *c){ [b setTitleColor:c forState:UIControlStateNormal]; });
    }
    if ([v isKindOfClass:UILabel.class] && ![v.superview isKindOfClass:UIButton.class] && !((UILabel *)v).attributedText.length) {
        UILabel *l=(UILabel *)v;
        XEAccentProperty(v,@"text",l.textColor,target,^(UIColor *c){ l.textColor=c; });
    }
    if (!objc_getAssociatedObject(v,&XEFixedRailColorOwnerKey))
        XEAccentProperty(v,@"background",v.backgroundColor,target,^(UIColor *c){ v.backgroundColor=c; });
    if ([v isKindOfClass:UIProgressView.class]) {
        UIProgressView *pv=(UIProgressView *)v;
        XEAccentProperty(v,@"progress",pv.progressTintColor,target,^(UIColor *c){ pv.progressTintColor=c; });
    }
}
static void XEApplyViewAccents(void) {
    UIColor *target=XEHasAccentOverride() ? XEAccentColor():nil;
    for (UIView *v in XERecoloredViews.allObjects) XEAccentView(v,target);
    if (!target) { [XERecoloredViews removeAllObjects]; return; }
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (![scene isKindOfClass:UIWindowScene.class] || scene.activationState==UISceneActivationStateBackground) continue;
        for (UIWindow *window in ((UIWindowScene *)scene).windows) {
            if (!window.rootViewController || window.windowLevel!=UIWindowLevelNormal || window.hidden) continue;
            NSMutableArray<UIView *> *queue=[NSMutableArray arrayWithObject:window];
            for (NSUInteger i=0;i<queue.count && i<4000;i++) {
                UIView *v=queue[i];
                if (v.hidden || v.alpha<0.01) continue;
                XEAccentView(v,target);
                [queue addObjectsFromArray:v.subviews];
            }
        }
    }
}
static char XECustomColorStateKey;
static NSHashTable<UIView *> *XECustomColored;
static void XEThemeProperty(UIView *v, NSString *key, UIColor *old, UIColor *target, NSArray<NSNumber *> *allowed, void (^set)(UIColor *)) {
    NSMutableDictionary *state=objc_getAssociatedObject(v,&XECustomColorStateKey);
    NSArray *entry=state[key];
    if (entry && ![old isEqual:entry[1]]) { [state removeObjectForKey:key]; entry=nil; }
    if (!target) { if (entry) { set(entry[0]); [state removeObjectForKey:key]; } return; }
    if (!entry && ![allowed containsObject:@(XERGBFromColor(old,v.traitCollection))]) return;
    if (!entry && [old isEqual:target]) return;
    if (!state) { state=[NSMutableDictionary new]; objc_setAssociatedObject(v,&XECustomColorStateKey,state,OBJC_ASSOCIATION_RETAIN_NONATOMIC); }
    if (!XECustomColored) XECustomColored=[NSHashTable weakObjectsHashTable];
    [XECustomColored addObject:v];
    state[key]=@[entry ? entry[0] : old,target];
    if (![old isEqual:target]) set(target);
}
static void XEThemeView(UIView *v, BOOL enabled) {
    // The rail is a plain backing view, not an independently themed surface.
    if (objc_getAssociatedObject(v,&XEFixedRailColorOwnerKey)) return;
    NSArray *keys=XEColorKeys();
    BOOL dim=[XEPrefs() integerForKey:XEThemeKey]==3;
    BOOL custom=[XEPrefs() boolForKey:XECustomThemeKey];
    NSInteger bgRGB=custom?[XEPrefs() integerForKey:keys[0]]:-1;
    NSInteger fgRGB=custom?[XEPrefs() integerForKey:keys[1]]:-1;
    NSInteger lineRGB=custom?[XEPrefs() integerForKey:keys[2]]:-1;
    UIColor *bg=enabled?XEColorFromRGB(bgRGB>=0?bgRGB:(dim?0x15202b:-1)):nil;
    UIColor *fg=enabled?XEColorFromRGB(fgRGB>=0?fgRGB:(dim?0xf7f9f9:-1)):nil;
    UIColor *line=enabled?XEColorFromRGB(lineRGB>=0?lineRGB:(dim?0x38444d:-1)):nil;
    NSString *className=NSStringFromClass(v.class).lowercaseString;
    BOOL surface=![v isKindOfClass:UIImageView.class] && ![v isKindOfClass:UIControl.class] &&
        ![v.layer isKindOfClass:AVPlayerLayer.class] && ![className containsString:@"video"] &&
        ![className containsString:@"media"] && ![className containsString:@"attachment"] &&
        ![className containsString:@"avatar"] && ![className containsString:@"photo"];
    NSArray *surfaces=@[@0xffffff,@0x000000,@0x15202b,@0x16181c,@0xf2f2f7,@0x1c1c1e,@0x0f1419,@0x242d34,@0x192734,@0x121212,@0x2c2c2e,@0xf7f9f9,@0x181c24,@0x181c23,@0x171b22,@0x181b23,@0x14171a,@0x101010,@0x101418,@0x202327,@0x202020,@0x191919,@0x111111,@0x1a1a1a,@0x1b1f27,@0x16191e,@0x181818];
    // Preserve image/player pixels. Recolor only opaque neutral UI surfaces.
    if (dim && !custom && surface) {
        NSInteger rgb=XERGBFromColor(v.backgroundColor,v.traitCollection);
        if (rgb>=0) {
            NSInteger r=(rgb>>16)&255,g=(rgb>>8)&255,b=rgb&255;
            if (MAX(r,MAX(g,b))<=55 && MAX(r,MAX(g,b))-MIN(r,MIN(g,b))<=25)
                surfaces=[surfaces arrayByAddingObject:@(rgb)];
        }
    }
    NSDictionary *state=objc_getAssociatedObject(v,&XECustomColorStateKey);
    if ((surface && ![v isKindOfClass:UISearchBar.class] && ![v isKindOfClass:UITextField.class]) || state[@"bg"]) XEThemeProperty(v,@"bg",v.backgroundColor,bg,surfaces,^(UIColor *c){v.backgroundColor=c;});
    if ([v isKindOfClass:UITextField.class] || [v isKindOfClass:UISearchBar.class]) {
        UIColor *field=enabled && dim && !custom?XEColorFromRGB(0x253341):bg;
        NSArray *fieldColors=[surfaces arrayByAddingObjectsFromArray:@[@0x151515,@0x141414,@0x131313,@0x253341,@0x14181d]];
        XEThemeProperty(v,@"field",v.backgroundColor,field,fieldColors,^(UIColor *c){v.backgroundColor=c;});
        if ([v isKindOfClass:UITextField.class]) {
            UITextField *input=(UITextField *)v;
            XEThemeProperty(v,@"inputText",input.textColor,fg,@[@0xffffff,@0x000000,@0x0f1419,@0xe7e9ea,@0xf7f9f9],^(UIColor *c){input.textColor=c;});
        }
        if (v.layer.backgroundColor) {
            UIColor *color=[UIColor colorWithCGColor:v.layer.backgroundColor];
            XEThemeProperty(v,@"fieldLayer",color,field,fieldColors,^(UIColor *c){v.layer.backgroundColor=c.CGColor;});
        }
    }
    if ([v isKindOfClass:UINavigationBar.class]) {
        UINavigationBar *bar=(UINavigationBar *)v;
        XEThemeProperty(v,@"barTint",bar.barTintColor,bg,surfaces,^(UIColor *c){bar.barTintColor=c;});
    }
    if ([v isKindOfClass:UITabBar.class]) {
        UITabBar *bar=(UITabBar *)v;
        XEThemeProperty(v,@"barTint",bar.barTintColor,bg,surfaces,^(UIColor *c){bar.barTintColor=c;});
    }
    if ([v isKindOfClass:UILabel.class] && ![v.superview isKindOfClass:UIButton.class]) {
        UILabel *label=(UILabel *)v;
        XEThemeProperty(v,@"fg",label.textColor,fg,@[@0xffffff,@0x000000,@0x0f1419,@0xe7e9ea,@0xf7f9f9,@0xe6e6e6],^(UIColor *c){label.textColor=c;});
        if (dim && !custom) XEThemeProperty(v,@"secondary",label.textColor,enabled?XEColorFromRGB(0x8899a6):nil,@[@0x536471,@0x71767b,@0x657786,@0x6e767d,@0x5b6570],^(UIColor *c){label.textColor=c;});
        else XEThemeProperty(v,@"secondary",label.textColor,nil,@[],^(UIColor *c){label.textColor=c;});
    }
    if (v.layer.borderWidth>0 && v.layer.borderColor) {
        UIColor *color=[UIColor colorWithCGColor:v.layer.borderColor];
        XEThemeProperty(v,@"line",color,line,@[@0x2f3336,@0xeff3f4,@0xc6c6c8,@0x38383a],^(UIColor *c){v.layer.borderColor=c.CGColor;});
    }
    if ([v isKindOfClass:UITableView.class]) {
        UITableView *t=(UITableView *)v;
        XEThemeProperty(v,@"separator",t.separatorColor,line,@[@0x2f3336,@0xeff3f4,@0xc6c6c8,@0x38383a],^(UIColor *c){t.separatorColor=c;});
    }
}
static void XEApplyCustomTheme(void) {
    BOOL enabled=[XEPrefs() boolForKey:XECustomThemeKey] || [XEPrefs() integerForKey:XEThemeKey]==3;
    for (UIView *v in XECustomColored.allObjects) XEThemeView(v,enabled);
    if (!enabled) { [XECustomColored removeAllObjects]; return; }
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) if ([scene isKindOfClass:UIWindowScene.class] && scene.activationState!=UISceneActivationStateBackground) {
        for (UIWindow *window in ((UIWindowScene *)scene).windows) {
            if (window.hidden || window.windowLevel!=UIWindowLevelNormal || !window.rootViewController) continue;
            NSMutableArray *queue=[NSMutableArray arrayWithObject:window];
            for (NSUInteger i=0;i<queue.count && i<3500;i++) { UIView *v=queue[i]; if (v.hidden || v.alpha<0.01) continue; XEThemeView(v,YES); [queue addObjectsFromArray:v.subviews]; }
        }
    }
}
static void XEApplyAppearance(void) {
    NSInteger style=[XEPrefs() integerForKey:XEThemeKey];
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (![scene isKindOfClass:UIWindowScene.class]) continue;
        for (UIWindow *window in ((UIWindowScene *)scene).windows) {
            if (!window.rootViewController || window.windowLevel!=UIWindowLevelNormal) continue;
            NSNumber *old=objc_getAssociatedObject(window,&XEWindowStyleKey);
            if (style==1 || style==2 || style==3) {
                if (!old) objc_setAssociatedObject(window,&XEWindowStyleKey,@(window.overrideUserInterfaceStyle),OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                UIUserInterfaceStyle target=style==1 ? UIUserInterfaceStyleLight : UIUserInterfaceStyleDark;
                if (window.overrideUserInterfaceStyle!=target) window.overrideUserInterfaceStyle=target;
            } else if (old) {
                window.overrideUserInterfaceStyle=old.integerValue;
                objc_setAssociatedObject(window,&XEWindowStyleKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }
            // デフォルト選択時はネイティブ tint を保持する。
            UIColor *prior=objc_getAssociatedObject(window,&XEWindowTintKey);
            if (XEHasAccentOverride()) {
                if (!prior) objc_setAssociatedObject(window,&XEWindowTintKey,window.tintColor ?: UIColor.systemBlueColor,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                UIColor *color=XEAccentColor();
                if (![window.tintColor isEqual:color]) window.tintColor=color;
            } else if (prior) {
                window.tintColor=prior; objc_setAssociatedObject(window,&XEWindowTintKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            }
        }
    }
    XEApplyViewAccents(); XEApplyCustomTheme();
}
static NSArray<NSString *> *XEDestinations(void) {
    return @[@"original", @"fixupx.com", @"fxtwitter.com", @"vxtwitter.com", @"x.com"];
}
static NSArray<NSString *> *XEDestinationNames(void) {
    return @[@"元のリンク", @"FixupX", @"FxTwitter", @"VXTwitter", @"x.com"];
}
static NSString *XEConverted(NSString *value) {
    if (![value isKindOfClass:NSString.class] || value.length > 8192) return value;
    NSString *dest = [XEPrefs() stringForKey:XEDestinationKey] ?: @"original";
    if (![XEDestinations() containsObject:dest]) dest = @"original";
    BOOL clean = [XEPrefs() boolForKey:XECleanKey];
    size_t n = XEConvertLink(value.UTF8String, dest.UTF8String, clean, NULL, 0);
    if (!n || n > 65536) return value;
    NSMutableData *buf = [NSMutableData dataWithLength:n];
    if (XEConvertLink(value.UTF8String, dest.UTF8String, clean, buf.mutableBytes, n) != n) return value;
    return [NSString stringWithUTF8String:buf.bytes] ?: value;
}

// 一般ペーストボード上の、送信されるポスト URL 表現だけを傍受する。
#import <stdatomic.h>
static BOOL XENativeBodyHook;
static atomic_ulong XECopyCalls, XECopyChanges, XEWriteCalls, XEGeneralWrites;
static NSUInteger XECopyHookCount = 0;
static NSString *XECopyClass = @"not installed";
static NSString *XELastChangedHost = @"none";
static NSString *XELastPostHost = @"none";
static NSString *XEKnownPostHost(NSString *value) {
    if (![value isKindOfClass:NSString.class]) return nil;
    NSURLComponents *parts=[NSURLComponents componentsWithString:value];
    NSString *host=parts.host.lowercaseString;
    if (!host || ![@[@"x.com",@"www.x.com",@"twitter.com",@"www.twitter.com",
        @"mobile.twitter.com",@"mobile.x.com",@"fixupx.com",@"fxtwitter.com",@"vxtwitter.com"]
        containsObject:host]) return nil;
    if ([parts.path rangeOfString:@"/status/" options:NSLiteralSearch].location==NSNotFound) return nil;
    return host;
}
static NSString *XECopyHostReport(void) {
    @synchronized (UIPasteboard.class) {
        return [NSString stringWithFormat:@"Setter calls: %lu\nGeneral writes: %lu\nLast converted host: %@\nLast outgoing post host: %@",
            (unsigned long)atomic_load(&XEWriteCalls),(unsigned long)atomic_load(&XEGeneralWrites),
            XELastChangedHost,XELastPostHost];
    }
}
static NSString *XETabDiscovery = @"not run";
static NSString *XEGeometryReport = @"not measured";
static NSUInteger XEViewLayoutHooks = 0;
static NSString *XEAvatarReport = @"not run";
static NSString *XESettingsReport = @"not tapped";
static NSString *XEDashReport = @"waiting for closed layout";
static NSString *XEDashSwipeReport = @"not checked";
static NSString *XEAccountReport = @"not tapped";
static NSString *XEProfileReport = @"not tapped";
static BOOL XEGeneral(UIPasteboard *p) {
    atomic_fetch_add(&XEWriteCalls,1);
    BOOL general = (p == UIPasteboard.generalPasteboard) ||
        [p.name isEqualToString:UIPasteboardNameGeneral];
    if (general) atomic_fetch_add(&XEGeneralWrites,1);
    return general;
}
static NSString *XEConvertOutgoing(NSString *value) {
    if (![value isKindOfClass:NSString.class]) return value;
    atomic_fetch_add(&XECopyCalls, 1);
    NSString *converted=XEConverted(value);
    BOOL changed=converted && ![converted isEqualToString:value];
    if (changed) atomic_fetch_add(&XECopyChanges,1);
    NSString *host=XEKnownPostHost(converted ?: value);
    if (host) {
        @synchronized (UIPasteboard.class) {
            XELastPostHost=host;
            if (changed) XELastChangedHost=host;
        }
    }
    return converted ?: value;
}
static BOOL XETextType(NSString *key) {
    if (!key) return NO;
    return [@[@"public.url", @"public.text", @"public.plain-text", @"public.utf8-plain-text", @"public.utf16-plain-text", @"public.utf16-external-plain-text"] containsObject:key];
}
static id XEConvertTypedRepresentation(id value, NSString *type) {
    if ([value isKindOfClass:NSData.class] &&
        ([type isEqualToString:@"public.utf16-plain-text"] ||
         [type isEqualToString:@"public.utf16-external-plain-text"]) &&
        [value length]<=8192) {
        const unsigned char *bytes=[value bytes];
        NSUInteger length=[value length];
        NSStringEncoding enc=NSUTF16StringEncoding;
        BOOL hasBOM=length>=2 && ((bytes[0]==0xff && bytes[1]==0xfe) ||
                                   (bytes[0]==0xfe && bytes[1]==0xff));
        if (!hasBOM) {
            // Apple プラットフォームでは public.utf16-plain-text は通常ネイティブエンディアン。
            // BOM のない外部 UTF-16 ストリームを勝手に解釈し直さない。
            if ([type isEqualToString:@"public.utf16-external-plain-text"]) return value;
            enc=NSUTF16LittleEndianStringEncoding;
        }
        NSString *original=[[NSString alloc] initWithData:value encoding:enc];
        if (!original) return value;
        NSString *converted=XEConvertOutgoing(original);
        if (![converted isEqualToString:original]) {
            if (hasBOM) {
                BOOL little=bytes[0]==0xff;
                NSData *body=[converted dataUsingEncoding:little?NSUTF16LittleEndianStringEncoding:NSUTF16BigEndianStringEncoding];
                if (!body) return value;
                NSMutableData *out=[NSMutableData dataWithBytes:bytes length:2];
                [out appendData:body];
                return out;
            }
            return [converted dataUsingEncoding:enc] ?: value;
        }
        return value;
    }

    if ([value isKindOfClass:NSString.class]) return XEConvertOutgoing(value);
    if ([value isKindOfClass:NSURL.class]) {
        NSString *original=[value absoluteString];
        NSString *converted=XEConvertOutgoing(original);
        if (![converted isEqualToString:original]) return [NSURL URLWithString:converted] ?: value;
    }
    if ([value isKindOfClass:NSData.class] && [value length]<=8192) {
        NSString *original=[[NSString alloc] initWithData:value encoding:NSUTF8StringEncoding];
        if (original) {
            NSString *converted=XEConvertOutgoing(original);
            if (![converted isEqualToString:original])
                return [converted dataUsingEncoding:NSUTF8StringEncoding] ?: value;
        }
    }
    return value;
}
static id XEConvertRepresentation(id value) {
    return XEConvertTypedRepresentation(value,nil);
}
static NSArray *XEConvertedItems(NSArray *items) {
    if (![items isKindOfClass:NSArray.class] || !items.count) return items;
    NSMutableArray *out=[items mutableCopy];
    for (NSUInteger i=0;i<items.count;i++) {
        if (![items[i] isKindOfClass:NSDictionary.class]) continue;
        NSDictionary *item=items[i];
        NSMutableDictionary *next=[item mutableCopy];
        for (id key in item) {
            if (![key isKindOfClass:NSString.class] || !XETextType(key)) continue;
            id value=XEConvertTypedRepresentation(item[key],key);
            if (value) next[key]=value;
        }
        out[i]=next;
    }
    return out;
}
static NSArray *XEConvertedArray(NSArray *values) {
    if (![values isKindOfClass:NSArray.class]) return values;
    NSMutableArray *out=[NSMutableArray arrayWithCapacity:values.count];
    for (id v in values) [out addObject:XEConvertRepresentation(v) ?: v];
    return out;
}
static void (*XEOrigString)(UIPasteboard *, SEL, NSString *);
static void (*XEOrigURL)(UIPasteboard *, SEL, NSURL *);
static void (*XEOrigItems)(UIPasteboard *, SEL, NSArray *);
static void (*XEOrigItemsOptions)(UIPasteboard *, SEL, NSArray *, NSDictionary *);
static void (*XEOrigStrings)(UIPasteboard *, SEL, NSArray *);
static void (*XEOrigURLs)(UIPasteboard *, SEL, NSArray *);
static void (*XEOrigAddItems)(UIPasteboard *, SEL, NSArray *);
static void (*XEOrigValue)(UIPasteboard *, SEL, id, NSString *);
static void (*XEOrigData)(UIPasteboard *, SEL, NSData *, NSString *);
static void XESetString(UIPasteboard *p, SEL s, NSString *v) {
    XEOrigString(p,s,XEGeneral(p)?XEConvertOutgoing(v):v);
}
static void XESetURL(UIPasteboard *p, SEL s, NSURL *v) {
    XEOrigURL(p,s,XEGeneral(p)?XEConvertRepresentation(v):v);
}
static void XESetItems(UIPasteboard *p, SEL s, NSArray *v) {
    XEOrigItems(p,s,XEGeneral(p)?XEConvertedItems(v):v);
}
static void XESetItemsOptions(UIPasteboard *p, SEL s, NSArray *v, NSDictionary *opts) {
    XEOrigItemsOptions(p,s,XEGeneral(p)?XEConvertedItems(v):v,opts);
}
static void XESetStrings(UIPasteboard *p, SEL s, NSArray *v) {
    XEOrigStrings(p,s,XEGeneral(p)?XEConvertedArray(v):v);
}
static void XESetURLs(UIPasteboard *p, SEL s, NSArray *v) {
    XEOrigURLs(p,s,XEGeneral(p)?XEConvertedArray(v):v);
}
static void XEAddItems(UIPasteboard *p, SEL s, NSArray *v) {
    XEOrigAddItems(p,s,XEGeneral(p)?XEConvertedItems(v):v);
}
static void XESetValue(UIPasteboard *p, SEL s, id v, NSString *type) {
    XEOrigValue(p,s,XEGeneral(p)&&XETextType(type)?XEConvertTypedRepresentation(v,type):v,type);
}
static void XESetData(UIPasteboard *p, SEL s, NSData *v, NSString *type) {
    XEOrigData(p,s,XEGeneral(p)&&XETextType(type)?XEConvertTypedRepresentation(v,type):v,type);
}
static IMP XEReplace(Class c, SEL s, IMP imp) {
    Method m = class_getInstanceMethod(c,s);
    if (!m) return NULL;
    IMP old = method_getImplementation(m);
    if (old == imp) return NULL;
    if (!class_addMethod(c,s,imp,method_getTypeEncoding(m))) {
        method_setImplementation(class_getInstanceMethod(c,s),imp);
    }
    return old;
}
// ペーストボード経路とは別の、X ネイティブのステータス共有 URL 生成処理。
static NSString *(*XEOrigStatusShare)(id, SEL, unsigned long long);
static NSString *(*XEOrigClassStatusShare)(id, SEL, unsigned long long, NSString *, long long);
static atomic_ulong XEShareCalls, XEShareChanges;
static NSUInteger XEShareHookCount;
static NSString *XEConvertShare(NSString *url) {
    atomic_fetch_add(&XEShareCalls,1);
    if (![url isKindOfClass:NSString.class]) return url;
    NSString *result=XEConverted(url);
    if (result && ![result isEqualToString:url]) atomic_fetch_add(&XEShareChanges,1);
    return result ?: url;
}
static NSString *XEStatusShare(id self, SEL cmd, unsigned long long param) {
    return XEConvertShare(XEOrigStatusShare(self,cmd,param));
}
static NSString *XEClassStatusShare(id self, SEL cmd, unsigned long long param, NSString *username, long long statusID) {
    return XEConvertShare(XEOrigClassStatusShare(self,cmd,param,username,statusID));
}
static BOOL XEHasObjectReturn(Class c, SEL selector, unsigned int argc) {
    if (!c) return NO;
    Method method=class_getInstanceMethod(c,selector);
    if (!method || method_getNumberOfArguments(method)!=argc) return NO;
    char type[16]={0};
    method_getReturnType(method,type,sizeof(type));
    return type[0]=='@';
}
static BOOL XEArgumentMatches(Method method, unsigned int index, const char *types) {
    char raw[32]={0};
    method_getArgumentType(method,index,raw,sizeof(raw));
    const char *type=raw;
    while (*type && strchr("rnNoORV",*type)) ++type;
    return *type && strchr(types,*type)!=NULL;
}
static void XEInstallStatusShare(void) {
    Class c=NSClassFromString(@"TFNTwitterStatus");
    if (!c) return;
    SEL instance=NSSelectorFromString(@"twitterURLForShareWithSParam:");
    SEL factory=NSSelectorFromString(@"twitterURLForShareWithSParam:username:statusID:");
    Class meta=object_getClass(c);
    if (!XEOrigStatusShare && XEHasObjectReturn(c,instance,3)) {
        XEOrigStatusShare=(__typeof__(XEOrigStatusShare))XEReplace(c,instance,(IMP)XEStatusShare);
        if (XEOrigStatusShare) XEShareHookCount++;
    }
    if (!XEOrigClassStatusShare && XEHasObjectReturn(meta,factory,5)) {
        XEOrigClassStatusShare=(__typeof__(XEOrigClassStatusShare))XEReplace(meta,factory,(IMP)XEClassStatusShare);
        if (XEOrigClassStatusShare) XEShareHookCount++;
    }
}
static NSString *XEShareReport(void) {
    return [NSString stringWithFormat:@"Share hooks: %lu/2\nShare calls: %lu\nShare changes: %lu",
        (unsigned long)XEShareHookCount,(unsigned long)atomic_load(&XEShareCalls),
        (unsigned long)atomic_load(&XEShareChanges)];
}
static void XEInstallCopy(void) {
    XEInstallStatusShare();
    // UIPasteboard はクラスクラスタ。具体的な general インスタンスをフックする。
    Class c=object_getClass(UIPasteboard.generalPasteboard);
    if (!c || XECopyHookCount) return;
    XECopyClass=NSStringFromClass(c);
#define XE_COPY_HOOK(slot, selector, fn) do { \
    slot=(__typeof__(slot))XEReplace(c,selector,(IMP)fn); \
    if (slot) XECopyHookCount++; \
} while (0)
    XE_COPY_HOOK(XEOrigString,@selector(setString:),XESetString);
    XE_COPY_HOOK(XEOrigURL,@selector(setURL:),XESetURL);
    XE_COPY_HOOK(XEOrigItems,@selector(setItems:),XESetItems);
    XE_COPY_HOOK(XEOrigItemsOptions,@selector(setItems:options:),XESetItemsOptions);
    XE_COPY_HOOK(XEOrigStrings,@selector(setStrings:),XESetStrings);
    XE_COPY_HOOK(XEOrigURLs,@selector(setURLs:),XESetURLs);
    XE_COPY_HOOK(XEOrigAddItems,@selector(addItems:),XEAddItems);
    XE_COPY_HOOK(XEOrigValue,@selector(setValue:forPasteboardType:),XESetValue);
    XE_COPY_HOOK(XEOrigData,@selector(setData:forPasteboardType:),XESetData);
#undef XE_COPY_HOOK
}

// XEnhanced 設定のみのポータブルなバックアップ。ホストのアカウントデータは決して読まない。
static NSArray<NSString *> *XEBackupBooleanKeys(void) {
    return [@[XECleanKey,XELayoutKey,XEVideoEnabledKey,XEImageEnabledKey,XEHidePromotedKey] arrayByAddingObjectsFromArray:XEExtraBoolKeys()];
}
static NSArray<NSString *> *XEBackupKeys(void) {
    return [[XEBackupBooleanKeys() arrayByAddingObjectsFromArray:@[XEDestinationKey,XEVideoQualityKey,XERightSizeKey,XERightCustomWidthKey,XEThemeKey,XEAccentKey,XENavOrderKey,XENavHiddenKey,XEFontKey,XELeftWidthKey,XERegularFontKey,XEBoldFontKey,XEPlayerRateKey]] arrayByAddingObjectsFromArray:XEColorKeys()];
}
static NSDictionary *XEBackupDefaults(void) {
    NSMutableDictionary *defaults=[@{XEDestinationKey:@"original",XECleanKey:@YES,XELayoutKey:@YES,XEVideoQualityKey:@0,
        XERightSizeKey:@1,XERightCustomWidthKey:@0,XELeftWidthKey:@80,XEVideoEnabledKey:@YES,XEImageEnabledKey:@YES,XEHidePromotedKey:@NO,XEThemeKey:@0,XEAccentKey:@0,XENavOrderKey:@[],XENavHiddenKey:@[],XEPiPKey:@NO,XECompactKey:@NO,XECustomThemeKey:@NO,XECardKey:@YES,XECollapseKey:@NO,XESplitEnabledKey:@YES,XEFontKey:@100, XEColorKeys()[0]:@(-1),XEColorKeys()[1]:@(-1),XEColorKeys()[2]:@(-1)} mutableCopy];
    for (NSString *key in XEFeatureBoolKeys()) defaults[key]=@NO;
    defaults[XERegularFontKey]=@"";
    defaults[XEBoldFontKey]=@"";
    defaults[XEPlayerRateKey]=@1;
    defaults[XENativeVideoRateKey]=@YES;
    return defaults.copy;
}
static BOOL XEBackupNumber(id value) {
    return [value isKindOfClass:NSNumber.class] && CFGetTypeID((__bridge CFTypeRef)value)!=CFBooleanGetTypeID() && isfinite([value doubleValue]);
}
static BOOL XEBackupValid(id input) {
    if (![input isKindOfClass:NSDictionary.class] || [input count]!=3 || ![input[@"format"] isEqual:@"XEnhanced.Settings"] ||
        !XEBackupNumber(input[@"schema"]) || ![@[@1,@2,@3,@4,@5,@6,@7,@8,@15,@16,@17,@18,@19] containsObject:input[@"schema"]]) return NO;
    id prefs=input[@"preferences"];
    if (![prefs isKindOfClass:NSDictionary.class]) return NO;
    if ([input[@"schema"] integerValue]==1) {
        NSArray *legacy=@[XECleanKey,XELayoutKey,XEVideoEnabledKey,XEImageEnabledKey,XEHidePromotedKey,XEDestinationKey,XEVideoQualityKey,XERightSizeKey,XERightCustomWidthKey];
        if ([prefs count]!=legacy.count) return NO;
        for (NSString *key in legacy) if (!prefs[key]) return NO;
        NSMutableDictionary *merged=[XEBackupDefaults() mutableCopy]; [merged addEntriesFromDictionary:prefs]; prefs=merged;
    }
    if ([input[@"schema"] integerValue]==2) {
        NSArray *legacy=@[XECleanKey,XELayoutKey,XEVideoEnabledKey,XEImageEnabledKey,XEHidePromotedKey,@"XEnhanced.BackgroundPlayback",XEDestinationKey,XEVideoQualityKey,XERightSizeKey,XERightCustomWidthKey,XEThemeKey,XEAccentKey,XENavOrderKey,XENavHiddenKey];
        if ([prefs count]!=legacy.count) return NO;
        for (NSString *key in legacy) if (!prefs[key]) return NO;
        NSMutableDictionary *merged=[XEBackupDefaults() mutableCopy]; [merged addEntriesFromDictionary:prefs]; prefs=merged;
    }
    if ([input[@"schema"] integerValue]==3) {
        NSMutableDictionary *legacy=[prefs mutableCopy];
        [legacy removeObjectForKey:@"XEnhanced.StartupFeed"]; prefs=legacy;
    }
    if ([input[@"schema"] integerValue]<6) {
        NSMutableDictionary *legacy=[prefs mutableCopy];
        [legacy removeObjectForKey:@"XEnhanced.BackgroundPlayback"]; prefs=legacy;
    }
    if ([input[@"schema"] integerValue]<7) {
        NSMutableDictionary *legacy=[prefs mutableCopy];
        [legacy removeObjectForKey:@"XEnhanced.ResumeTimeline"];
        [legacy removeObjectForKey:@"XEnhanced.StartupRefresh"];
        prefs=legacy;
    }
    if ([input[@"schema"] integerValue]<8 && !prefs[XELeftWidthKey]) {
        NSMutableDictionary *legacy=[prefs mutableCopy];
        legacy[XELeftWidthKey]=@80; prefs=legacy;
    }
    if ([input[@"schema"] integerValue]<=8) {
        NSMutableDictionary *legacy=[prefs mutableCopy];
        NSDictionary *defaults=XEBackupDefaults();
        for (NSString *key in XEFeatureBoolKeys()) if (!legacy[key]) legacy[key]=defaults[key];
        prefs=legacy;
    }
    if ([input[@"schema"] integerValue]<16) {
        NSMutableDictionary *legacy=[prefs mutableCopy];
        for (NSString *key in @[XERegularFontKey,XEBoldFontKey,XEPlayerRateKey])
            if (!legacy[key]) legacy[key]=XEBackupDefaults()[key];
        prefs=legacy;
    }
    if ([input[@"schema"] integerValue]<17) {
        NSMutableDictionary *legacy=[prefs mutableCopy];
        if (!legacy[XENativeVideoRateKey]) legacy[XENativeVideoRateKey]=@YES;
        prefs=legacy;
    }
    if ([input[@"schema"] integerValue]<18) {
        NSMutableDictionary *legacy=[prefs mutableCopy];
        [legacy removeObjectsForKeys:@[XELegacyClassicAppearanceKey,XELegacyGlassSettingsKey]];
        prefs=legacy;
    }
    if ([input[@"schema"] integerValue]<19 && !prefs[XESplitEnabledKey]) {
        NSMutableDictionary *legacy=[prefs mutableCopy]; legacy[XESplitEnabledKey]=@YES; prefs=legacy;
    }
    if ([prefs count]!=XEBackupKeys().count) return NO;
    for (NSString *key in XEBackupKeys()) if (!prefs[key]) return NO;
    for (NSString *key in XEBackupBooleanKeys()) {
        id v=prefs[key];
        if (![v isKindOfClass:NSNumber.class] || CFGetTypeID((__bridge CFTypeRef)v)!=CFBooleanGetTypeID()) return NO;
    }
    if (![XEDestinations() containsObject:prefs[XEDestinationKey]]) return NO;
    if (!XEBackupNumber(prefs[XEVideoQualityKey]) || ![XEVideoQualityValues() containsObject:prefs[XEVideoQualityKey]]) return NO;
    if (!XEBackupNumber(prefs[XERightSizeKey]) || ![@[@0,@1,@2] containsObject:prefs[XERightSizeKey]]) return NO;
    if (!XEBackupNumber(prefs[XEThemeKey]) || ![@[@0,@1,@2,@3] containsObject:prefs[XEThemeKey]]) return NO;
    if (!XEBackupNumber(prefs[XEAccentKey]) || ![@[@0,@1,@2,@3,@4,@5] containsObject:prefs[XEAccentKey]]) return NO;
    if (!XENavArrayValid(prefs[XENavOrderKey],YES) || !XENavArrayValid(prefs[XENavHiddenKey],NO)) return NO;
    if (!XEBackupNumber(prefs[XEFontKey]) || ![@[@85,@90,@95,@100,@105,@110,@115,@120,@125] containsObject:prefs[XEFontKey]]) return NO;
    for (NSString *key in XEColorKeys()) { id n=prefs[key]; if (!XEBackupNumber(n) || [n doubleValue]!=[n integerValue] || [n integerValue]<-1 || [n integerValue]>0xffffff) return NO; }
    for (NSString *key in @[XERegularFontKey,XEBoldFontKey])
        if (![prefs[key] isKindOfClass:NSString.class] || [prefs[key] length]>256) return NO;
    if (!XEBackupNumber(prefs[XEPlayerRateKey]) || ![XEPlayerRates() containsObject:prefs[XEPlayerRateKey]]) return NO;
    id left=prefs[XELeftWidthKey];
    if (!XEBackupNumber(left) || [left doubleValue]<XEMinLeftWidth || [left doubleValue]>XEMaxLeftWidth) return NO;
    id w=prefs[XERightCustomWidthKey];
    if (!XEBackupNumber(w)) return NO;
    double width=[w doubleValue];
    return width==0 || (width>=XEMinRightWidth && width<=XEMaxCustomRightWidth);
}
static NSDictionary *XEBackupSnapshot(void) {
    NSMutableDictionary *prefs=[XEBackupDefaults() mutableCopy];
    for (NSString *key in XEBackupBooleanKeys()) prefs[key]=@([XEPrefs() boolForKey:key]);
    NSString *dest=[XEPrefs() stringForKey:XEDestinationKey];
    if (dest && [XEDestinations() containsObject:dest]) prefs[XEDestinationKey]=dest;
    NSNumber *q=@([XEPrefs() integerForKey:XEVideoQualityKey]);
    if ([XEVideoQualityValues() containsObject:q]) prefs[XEVideoQualityKey]=q;
    NSNumber *size=@([XEPrefs() integerForKey:XERightSizeKey]);
    if ([@[@0,@1,@2] containsObject:size]) prefs[XERightSizeKey]=size;
    double width=[XEPrefs() doubleForKey:XERightCustomWidthKey];
    if (isfinite(width) && width>=XEMinRightWidth && width<=XEMaxCustomRightWidth) prefs[XERightCustomWidthKey]=@(width);
    for (NSString *key in @[XEThemeKey,XEAccentKey]) {
        NSInteger value=[XEPrefs() integerForKey:key];
        if (value>=0 && value<([key isEqual:XEThemeKey] ? 4 : 6)) prefs[key]=@(value);
    }
    NSArray *order=[XEPrefs() arrayForKey:XENavOrderKey];
    if (XENavArrayValid(order,YES)) prefs[XENavOrderKey]=order;
    prefs[XENavHiddenKey]=XENavHidden();
    for (NSString *key in [@[XEFontKey] arrayByAddingObjectsFromArray:XEColorKeys()]) prefs[key]=@([XEPrefs() integerForKey:key]);
    double left=[XEPrefs() doubleForKey:XELeftWidthKey];
    if (isfinite(left) && left>=XEMinLeftWidth && left<=XEMaxLeftWidth) prefs[XELeftWidthKey]=@(left);
    for (NSString *key in @[XERegularFontKey,XEBoldFontKey]) {
        NSString *name=[XEPrefs() stringForKey:key];
        if (name.length<=256) prefs[key]=name ?: @"";
    }
    prefs[XEPlayerRateKey]=@(XEPreferredPlayerRate());
    return @{@"format":@"XEnhanced.Settings",@"schema":@19,@"preferences":prefs.copy};
}
static void XEBackupApply(NSDictionary *prefs) {
    NSMutableDictionary *merged=[XEBackupDefaults() mutableCopy]; [merged addEntriesFromDictionary:prefs]; prefs=merged;
    for (NSString *key in XEBackupKeys()) {
        if ([key isEqualToString:XERightCustomWidthKey] && [prefs[key] doubleValue]==0) [XEPrefs() removeObjectForKey:key];
        else [XEPrefs() setObject:prefs[key] forKey:key];
    }
}

static void XEPresentWebPage(UIViewController *presenter, NSURL *url) {
    if (!presenter.viewIfLoaded.window || presenter.presentedViewController ||
        presenter.isBeingPresented || presenter.isBeingDismissed || !url) return;
    SFSafariViewController *browser=[[SFSafariViewController alloc] initWithURL:url];
    browser.modalPresentationStyle=UIModalPresentationFullScreen;
    [presenter presentViewController:browser animated:YES completion:nil];
}

static void XETimelineTick(void);
static void XERefreshRunningVideoRates(void);
static void XEConvenienceTick(void);
void XEInstallWebLoginHooks(void);
typedef NS_ENUM(NSInteger, XESettingsPage) {
    XESettingsHome, XESettingsLayout, XESettingsMedia, XESettingsTimeline,
    XESettingsBackup, XESettingsLinks, XESettingsAppearance, XESettingsNavigation,
    XESettingsPlayback, XESettingsProfile, XESettingsPost
};
@interface XESettingsController : UITableViewController <UIDocumentPickerDelegate, UIColorPickerViewControllerDelegate, UIFontPickerViewControllerDelegate>
@property(nonatomic) XESettingsPage page;
@property(nonatomic,copy) NSString *colorKey;
@property(nonatomic,copy) NSString *fontKey;
@end
@implementation XESettingsController
- (NSArray<NSArray<NSNumber *> *> *)categoryGroups {
    BOOL pad=self.traitCollection.userInterfaceIdiom==UIUserInterfaceIdiomPad;
    NSArray *display=@[@(XESettingsNavigation),@(XESettingsAppearance),@(XESettingsTimeline),@(XESettingsPost),@(XESettingsProfile)];
    if (pad) display=[@[@(XESettingsLayout)] arrayByAddingObjectsFromArray:display];
    return @[display, @[@(XESettingsMedia),@(XESettingsPlayback),@(XESettingsLinks)], @[@(XESettingsBackup)]];
}
- (XESettingsPage)categoryAtIndex:(NSIndexPath *)index {
    return (XESettingsPage)[self categoryGroups][index.section][index.row].integerValue;
}
- (NSString *)pageTitle:(XESettingsPage)page {
    return @[@"XEnhanced", @"レイアウト", @"ダウンロード", @"タイムライン", @"バックアップ", @"リンク", @"外観", @"ナビゲーション", @"動画プレイヤー", @"プロフィール", @"ポスト操作"][page];
}
- (NSArray<NSNumber *> *)sections {
    switch (self.page) {
        case XESettingsLayout: return @[@1,@19,@3,@12];
        case XESettingsMedia: return @[@4,@2,@25];
        case XESettingsTimeline: return @[@30,@13,@14,@26,@5,@20];
        case XESettingsBackup: return @[@6];
        case XESettingsLinks: return @[@0,@1,@21,@24];
        case XESettingsAppearance: return @[@7,@8,@17];
        case XESettingsNavigation: return @[@9,@10];
        case XESettingsPlayback: return @[@23,@28,@18];
        case XESettingsProfile: return @[@22];
        case XESettingsPost: return @[@29,@16];
        default: return @[];
    }
}
- (NSIndexPath *)legacyIndex:(NSIndexPath *)index {
    NSInteger section=[self sections][index.section].integerValue;
    NSInteger row=index.row;
    if (section==1) row=self.page==XESettingsLayout ? 1 : (row==0 ? 0 : 2);
    return [NSIndexPath indexPathForRow:row inSection:section];
}
- (NSString *)summaryForPage:(XESettingsPage)page {
    switch (page) {
        case XESettingsLayout: {
            if (![XEPrefs() boolForKey:XELayoutKey]) return [XEPrefs() boolForKey:XESplitEnabledKey] ? @"純正タブ · 詳細は右" : @"純正タブ · 詳細は中央";
            if (![XEPrefs() boolForKey:XESplitEnabledKey]) return @"詳細は中央 · 右カラム維持";
            double width=[XEPrefs() doubleForKey:XERightCustomWidthKey];
            return [NSString stringWithFormat:@"左 %.0f pt · 右 %@",[XEPrefs() doubleForKey:XELeftWidthKey],width>0 ? [NSString stringWithFormat:@"%.0f pt",width] : @"自動"];
        }
        case XESettingsMedia: {
            NSInteger i=[XEVideoQualityValues() indexOfObject:@([XEPrefs() integerForKey:XEVideoQualityKey])];
            NSString *quality=i>=0 && i<(NSInteger)XEVideoQualityNames().count ? XEVideoQualityNames()[i] : @"最高画質";
            return [XEPrefs() boolForKey:XEVideoEnabledKey] ? [NSString stringWithFormat:@"動画 · %@",quality] : @"動画保存オフ";
        }
        case XESettingsProfile: return @"公開情報・件数・加入案内";
        case XESettingsPost: return @"本文コピー・画像カード";
        case XESettingsTimeline: return [XEPrefs() boolForKey:XEHidePromotedKey] ? @"広告カード非表示" : @"標準表示";
        case XESettingsBackup: return @"設定の保存・復元・初期化";
        case XESettingsAppearance: { NSInteger i=[XEPrefs() integerForKey:XEThemeKey]; return i>=0 && i<(NSInteger)XEThemeNames().count ? XEThemeNames()[i] : XEThemeNames()[0]; }
        case XESettingsNavigation: return [NSString stringWithFormat:@"並べ替え · %lu件非表示",(unsigned long)XENavHidden().count];
        case XESettingsPlayback: return [XEPrefs() boolForKey:XEPiPKey] ? @"PiPオン" : @"PiPオフ";
        case XESettingsLinks: {
            NSString *selected=[XEPrefs() stringForKey:XEDestinationKey] ?: @"original";
            NSUInteger i=[XEDestinations() indexOfObject:selected];
            return i<XEDestinationNames().count ? XEDestinationNames()[i] : @"元のリンク";
        }
        default: return @"";
    }
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.title=[self pageTitle:self.page];
    self.navigationItem.largeTitleDisplayMode=self.page==XESettingsHome ? UINavigationItemLargeTitleDisplayModeAlways : UINavigationItemLargeTitleDisplayModeNever;
    self.navigationItem.rightBarButtonItem=[[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self action:@selector(done)];
    if (self.page==XESettingsNavigation) [self updateNavigationEditButton];
    self.tableView.backgroundColor=UIColor.systemGroupedBackgroundColor;
    self.tableView.rowHeight=UITableViewAutomaticDimension;
    self.tableView.estimatedRowHeight=56;
}
- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self.tableView reloadData];
}
- (void)updateNavigationEditButton {
    if (self.page!=XESettingsNavigation) return;
    UIBarButtonItem *button=self.isEditing ? [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"checkmark"] style:UIBarButtonItemStyleDone target:self action:@selector(toggleNavigationEdit)] : [[UIBarButtonItem alloc] initWithTitle:@"編集" style:UIBarButtonItemStylePlain target:self action:@selector(toggleNavigationEdit)];
    button.accessibilityLabel=self.isEditing ? @"編集を確定" : @"編集";
    self.navigationItem.rightBarButtonItems=@[button];
}
- (void)toggleNavigationEdit { [self setEditing:!self.isEditing animated:YES]; }
- (void)setEditing:(BOOL)editing animated:(BOOL)animated {
    [super setEditing:editing animated:animated];
    [self updateNavigationEditButton];
}
- (void)done {
    [self dismissViewControllerAnimated:YES completion:^{
        XETimelineTick();
        XEConvenienceTick();
    }];
}
- (NSInteger)numberOfSectionsInTableView:(UITableView *)table { return self.page==XESettingsHome ? [self categoryGroups].count : [self sections].count; }
- (NSInteger)tableView:(UITableView *)table numberOfRowsInSection:(NSInteger)section {
    if (self.page==XESettingsHome) return [self categoryGroups][section].count;
    section=[self sections][section].integerValue;
    if (section==0) return XEDestinations().count;
    if (section==1) return self.page==XESettingsLayout ? 1 : 2;
    if (section==2) return XEVideoQualityValues().count;
    if (section==3 || section==19) return 2;
    if (section==4) return 2;
    if (section==5) return 1;
    if (section==7) return XEThemeNames().count;
    if (section==8) return XEAccentNames().count;
    if (section==9) return XENavOrder().count;
    if (section==10) return 1;
    if (section==12) return 2;
    if (section==16 || section==18) return 1;
    if (section==13) return 1;
    if (section==14) return 9;
    if (section==17) return 5;
    if (section==24) return 1;
    if (section==26) return 3;
    if (section==30) return 3;
    if (section==28) return XEPlayerRates().count;
    if (section>=20) return XEFeatureRows(section).count;
    return section==6 ? 3 : 0;
}
- (NSString *)tableView:(UITableView *)table titleForHeaderInSection:(NSInteger)section {
    if (self.page==XESettingsHome) return @[@"表示と操作",@"メディアとリンク",@"設定管理"][section];
    section=[self sections][section].integerValue;
    if (section==0) return @"コピー時のリンク形式";
    if (section==1) return self.page==XESettingsLayout ? @"表示モード" : @"リンクの整理";
    if (section==2) return @"動画の保存画質";
    if (section==3) return @"右カラムの幅";
    if (section==19) return @"左サイドバーの幅";
    if (section==4) return @"メディア保存";
    if (section==5) return @"タイムライン";
    if (section==7) return @"表示モード";
    if (section==8) return @"アクセントカラー";
    if (section==9) return @"表示するタブ・順序";
    if (section==10) return @"リセット";
    if (section==12) return @"右側の表示";
    if (section==13) return @"閲覧設定";
    if (section==14) return @"ポスト文字サイズ";
    if (section==16) return @"ポスト画像";
    if (section==17) return @"カスタムテーマ";
    if (section==18) return @"ピクチャ・イン・ピクチャ";
    if (section==20) return @"タイムライン";
    if (section==21) return @"ポストのリンク";
    if (section==22) return @"プロフィール";
    if (section==23) return @"専用プレイヤー";
    if (section==24) return @"Web";
    if (section==25) return @"保存先";
    if (section==26) return @"ポストのフォント";
    if (section==28) return @"再生速度";
    if (section==29) return @"クリップボード";
    if (section==30) return @"プロフィールアイコンサイズ";
    return @"設定の管理";
}
- (NSString *)tableView:(UITableView *)table titleForFooterInSection:(NSInteger)section {
    if (self.page==XESettingsHome && section!=2) return nil;
    if (self.page==XESettingsHome) {
        BOOL phone=self.traitCollection.userInterfaceIdiom==UIUserInterfaceIdiomPhone;
        NSString *footer=[NSString stringWithFormat:@"XEnhanced %s\n%@",XEVersion(),phone?@"iPhone · 純正レイアウト / 下部タブ編集":@"iPad · 縦横対応"];
        return footer;
    }
    section=[self sections][section].integerValue;
    if (section==20) return @"対応する純正ビューがある場合に反映します。設定を閉じてタイムラインを開き直してください。";
    if (section==21) return @"ポストのメニューに表示します。純正メニューを検出できない場合は共有ボタンを長押ししてください。";
    if (section==22) return @"コピーはプロフィールの…メニューから。件数の完全表示は純正UIが数値を提供する場合に対応します。";
    if (section==23) return @"取得可能なMP4を専用プレイヤーで再生します。";
    if (section==24) return @"X へのログインは Web ログイン画面で行います。通常のログイン導線も Web ログインになります。";
    if (section==25) return @"写真への追加権限が利用できない場合は、共有シートを表示します。";
    if (section==26) return @"端末のフォントから通常・太字を個別に選べます。未選択の書体はポストの標準を使います。";
    if (section==28) return @"専用プレイヤーの初期速度です。標準プレイヤーは上の設定がオンで、対応するポスト動画の場合に適用します。";
    if (section==29) return @"ポストのメニューから本文をコピーします。";
    if (section==30) return @"初期状態はiPhone・iPadともにX純正のサイズです。必要な場合のみサイズ調整をオンにしてください（32〜72pt）。以前の設定値はオンにした場合のみ使用されます。";
    if (section==0) return @"ポストURLをコピーすると、選択した形式に自動変換します。";
    if (section==1) return self.page==XESettingsLayout ? @"PC風レイアウトをオフにすると純正タブに戻り、トレンド等は右側に表示しません。スプリットビューがオンの場合、ポスト詳細を開いた時だけ右カラムを表示します。" : nil;
    if (section==2) return @"選択した画質以下のMP4を優先します。該当する画質がない場合は利用可能な最低画質を選びます。解像度不明の場合は利用可能なMP4を使用します。";
    if (section==12) return @"PC風レイアウトではオフでも右側のトレンド等を維持します。純正レイアウトではオンの時だけポスト詳細を右に表示し、オフでは右カラムを表示しません。折りたたみはPC風レイアウト用です。";
    if (section==19) return @"60〜140pt。中央400ptと右200ptを優先し、狭い画面では幅を制限します。変更はスライダーを離した時に適用します。";
    if (section==3) return @"スライダーまたは右カラムの左端をドラッグして調整。中央は最低400ptを確保するため、画面幅に応じて実際の幅は制限されます。";
    if (section==4) return @"ポストのメニューに保存項目を表示します。画像は取得可能な原画質を使用します。";
    if (section==5) return @"広告と判定できる表示項目を除外します。切り替え後はタイムラインを更新してください。動画専用フィード等は対象外の場合があります。";
    if (section==7) return @"UIKitの表示モードを変更します。X独自の配色には反映されない場合があります。";
    if (section==8) return @"標準の青色を使用する対応ボタン・ラベル・背景・進捗バーも変更します。画像や独自描画の固定色は対象外です。";
    if (section==9) {
        NSString *note=@"タップで表示・非表示、編集ボタンからドラッグで並べ替え。認識できた純正タブのみ対象です。ホーム・設定・アカウントは固定。iPhoneでは下部に存在するタブのみ変更できます。";
        return self.traitCollection.userInterfaceIdiom==UIUserInterfaceIdiomPhone ? [note stringByAppendingFormat:@"\n\niPhone適用状況：%@",XEPhoneNavStatus] : note;
    }
    if (section==10) return @"純正の順序と表示に戻します。";
    if (section==12) return @"右端のボタンで開閉できます。Guide が利用できない場合は、中央のポストを開くと対応する詳細を右側に表示します。";
    if (section==13) return @"対応するポストの余白と文字密度を調整します。コンパクト時は文字を設定値の90%（最低75%）にします。固定サイズのセルでは高さが変わらない場合があります。";
    if (section==14) return @"対応するポスト本文とラベルに適用します。コンパクト表示では更に文字を縮めます。";
    if (section==16) return @"ポストのメニューから本文と添付メディア（最大20件）を画像カードにします。";
    if (section==17) return @"対応する背景・文字・境界線を変更します。色の組み合わせによっては見にくくなります。";
    if (section==18) return @"専用プレイヤーの標準PiPボタンを利用します。端末と動画、X本体の音声バックグラウンドモードの対応が必要です。";
    return @"XEnhancedの設定だけをJSONで保存します。アカウント情報、ログイン状態、X本体の設定には触れません。";
}
- (UITableViewCell *)tableView:(UITableView *)table cellForRowAtIndexPath:(NSIndexPath *)index {
    if (self.page==XESettingsHome) {
        XESettingsPage page=[self categoryAtIndex:index];
        UITableViewCell *cell=[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:nil];
        NSArray *symbols=@[@"",@"rectangle.split.3x1",@"arrow.down.circle",@"list.bullet.rectangle",@"archivebox",@"link",@"paintpalette",@"sidebar.left",@"play.rectangle",@"person.crop.circle",@"doc.on.doc"];
        NSArray *colors=@[UIColor.labelColor,UIColor.systemBlueColor,UIColor.systemGreenColor,UIColor.systemOrangeColor,UIColor.systemPurpleColor,UIColor.systemTealColor,UIColor.systemPinkColor,UIColor.systemIndigoColor,UIColor.systemRedColor,UIColor.systemTealColor,UIColor.systemBlueColor];
        cell.imageView.image=[UIImage systemImageNamed:symbols[page] withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:23 weight:UIImageSymbolWeightMedium]];
        cell.imageView.tintColor=colors[page];
        cell.backgroundColor=UIColor.secondarySystemGroupedBackgroundColor;
        cell.textLabel.text=[self pageTitle:page];
        cell.textLabel.font=[UIFont preferredFontForTextStyle:UIFontTextStyleBody];
        cell.textLabel.adjustsFontForContentSizeCategory=YES;
        cell.detailTextLabel.text=[self summaryForPage:page];
        cell.detailTextLabel.textColor=UIColor.secondaryLabelColor;
        cell.detailTextLabel.numberOfLines=0;
        cell.detailTextLabel.adjustsFontForContentSizeCategory=YES;
        cell.accessoryType=UITableViewCellAccessoryDisclosureIndicator;
        return cell;
    }
    index=[self legacyIndex:index];
    UITableViewCell *cell=[[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
    cell.textLabel.adjustsFontForContentSizeCategory=YES;
    cell.textLabel.numberOfLines=0;
    if (index.section==30) {
        if (index.row==0) {
            cell.textLabel.text=@"アイコンサイズを調整する";
            UISwitch *toggle=[UISwitch new]; toggle.on=XEAvatarEnabled();
            [toggle addTarget:self action:@selector(xeAvatarToggleChanged:) forControlEvents:UIControlEventValueChanged];
            cell.accessoryView=toggle; cell.selectionStyle=UITableViewCellSelectionStyleNone;
            return cell;
        }
        if (index.row==2) { cell.textLabel.text=@"X純正のサイズに戻す"; return cell; }
        cell.textLabel.text=XEAvatarEnabled()?[NSString stringWithFormat:@"%ld pt",(long)XEAvatarSize()]:@"X純正（自動）";
        UISlider *slider=[[UISlider alloc] initWithFrame:CGRectMake(0,0,150,32)];
        slider.minimumValue=32; slider.maximumValue=72; slider.value=XEAvatarSize();
        slider.enabled=XEAvatarEnabled();
        slider.accessibilityLabel=@"プロフィールアイコンサイズ";
        [slider addTarget:self action:@selector(xeAvatarSliderChanged:) forControlEvents:UIControlEventValueChanged];
        cell.accessoryView=slider; cell.selectionStyle=UITableViewCellSelectionStyleNone;
        return cell;
    }
    if (index.section>=12 && index.section!=19) {
        NSString *key=nil;
        if (index.section==24) {
            cell.textLabel.text=@"XにWebログイン";
            cell.accessoryType=UITableViewCellAccessoryDisclosureIndicator;
            return cell;
        }
        if (index.section==26) {
            if (index.row==2) {
                cell.textLabel.text=@"標準フォントに戻す";
            } else {
                NSString *name=[XEPrefs() stringForKey:index.row==0?XERegularFontKey:XEBoldFontKey];
                UIFont *preview=name.length?[UIFont fontWithName:name size:17]:nil;
                NSString *type=index.row==0?@"通常":@"太字";
                cell.textLabel.text=[NSString stringWithFormat:@"%@ · %@",type,preview.fontName ?: @"標準"];
                if (preview) cell.textLabel.font=[[UIFontMetrics metricsForTextStyle:UIFontTextStyleBody] scaledFontForFont:preview];
                cell.accessoryType=UITableViewCellAccessoryDisclosureIndicator;
            }
            return cell;
        }
        if (index.section==28) {
            NSNumber *rate=XEPlayerRates()[index.row];
            cell.textLabel.text=[NSString stringWithFormat:@"%@×",rate];
            if (rate.floatValue==XEPreferredPlayerRate()) cell.accessoryType=UITableViewCellAccessoryCheckmark;
            return cell;
        }
        NSArray<NSArray<NSString *> *> *featureRows=XEFeatureRows(index.section);
        if (index.row<featureRows.count) {
            key=featureRows[index.row][0];
            cell.textLabel.text=featureRows[index.row][1];
        }
        if (index.section==12) { key=index.row==0?XESplitEnabledKey:XECollapseKey; cell.textLabel.text=index.row==0?@"スプリットビュー":@"右側を折りたたむ"; }
        if (index.section==13) { key=XECompactKey; cell.textLabel.text=@"コンパクトモード"; }
        if (index.section==16) { key=XECardKey; cell.textLabel.text=@"ポストを画像として保存"; }
        if (index.section==18) { key=XEPiPKey; cell.textLabel.text=@"専用プレイヤーでPiPを有効化"; }
        if (index.section==14) { NSInteger value=85+index.row*5; cell.textLabel.text=[NSString stringWithFormat:@"%ld%%",(long)value]; cell.accessoryType=[XEPrefs() integerForKey:XEFontKey]==value?UITableViewCellAccessoryCheckmark:UITableViewCellAccessoryNone; }
        if (index.section==17) {
            if (index.row==0) { key=XECustomThemeKey; cell.textLabel.text=@"カスタムテーマを有効化"; }
            else if (index.row==4) cell.textLabel.text=@"カスタムカラーをリセット";
            else { NSInteger rgb=[XEPrefs() integerForKey:XEColorKeys()[index.row-1]]; cell.textLabel.text=[NSString stringWithFormat:@"%@ · %@",@[@"背景色",@"文字色",@"境界線"][index.row-1],rgb<0?@"標準":[NSString stringWithFormat:@"#%06lX",(unsigned long)rgb]]; cell.imageView.image=[UIImage systemImageNamed:@"circle.fill"]; cell.imageView.tintColor=XEColorFromRGB(rgb) ?: UIColor.secondaryLabelColor; cell.accessoryType=UITableViewCellAccessoryDisclosureIndicator; }
        }
        if (key) { UISwitch *toggle=[UISwitch new]; toggle.tag=100+[XEExtraBoolKeys() indexOfObject:key]; toggle.on=[XEPrefs() boolForKey:key]; [toggle addTarget:self action:@selector(toggleChanged:) forControlEvents:UIControlEventValueChanged]; cell.accessoryView=toggle; cell.selectionStyle=UITableViewCellSelectionStyleNone; }
        return cell;
    }
    if (index.section==7 || index.section==8) {
        NSArray *names=index.section==7 ? XEThemeNames() : XEAccentNames();
        NSString *key=index.section==7 ? XEThemeKey : XEAccentKey;
        cell.textLabel.text=names[index.row];
        if (index.section==8 && index.row>0) {
            NSArray *colors=@[UIColor.labelColor,UIColor.systemBlueColor,UIColor.systemPurpleColor,UIColor.systemPinkColor,UIColor.systemGreenColor,UIColor.systemOrangeColor];
            cell.imageView.image=[UIImage systemImageNamed:@"circle.fill"];
            cell.imageView.tintColor=colors[index.row];
        }
        cell.accessoryType=[XEPrefs() integerForKey:key]==index.row ? UITableViewCellAccessoryCheckmark : UITableViewCellAccessoryNone;
    } else if (index.section==9) {
        NSString *key=XENavOrder()[index.row];
        cell.textLabel.text=XENavNames()[[XENavIDs() indexOfObject:key]];
        cell.accessoryType=[XENavHidden() containsObject:key] ? UITableViewCellAccessoryNone : UITableViewCellAccessoryCheckmark;
        cell.showsReorderControl=YES;
    } else if (index.section==10) {
        cell.textLabel.text=@"ナビゲーションを標準に戻す";
    } else if (index.section == 0) {
        cell.textLabel.text=XEDestinationNames()[index.row];
        NSString *selected=[XEPrefs() stringForKey:XEDestinationKey] ?: @"original";
        cell.accessoryType=[selected isEqualToString:XEDestinations()[index.row]] ? UITableViewCellAccessoryCheckmark : UITableViewCellAccessoryNone;
    } else if (index.section == 2) {
        cell.textLabel.text=XEVideoQualityNames()[index.row];
        NSInteger selected=[XEPrefs() integerForKey:XEVideoQualityKey];
        cell.accessoryType=selected==XEVideoQualityValues()[index.row].integerValue ? UITableViewCellAccessoryCheckmark : UITableViewCellAccessoryNone;
    } else if (index.section==3 || index.section==19) {
        BOOL left=index.section==19;
        if (index.row==0) {
            CGFloat saved=[XEPrefs() doubleForKey:left?XELeftWidthKey:XERightCustomWidthKey];
            CGFloat preferred=saved>0 ? saved : 340.0;
            UILabel *label=[UILabel new];
            label.tag=10401;
            label.font=[UIFont preferredFontForTextStyle:UIFontTextStyleHeadline];
            label.adjustsFontForContentSizeCategory=YES;
            label.text=saved>0 ? [NSString stringWithFormat:@"設定幅：%.0f pt",saved] : @"設定幅：自動";
            UISlider *slider=[UISlider new];
            slider.minimumValue=left?XEMinLeftWidth:XEMinRightWidth; slider.maximumValue=left?XEMaxLeftWidth:XEMaxCustomRightWidth;
            slider.value=MIN(slider.maximumValue,MAX(slider.minimumValue,preferred));
            slider.accessibilityLabel=left?@"左サイドバーの幅":@"右カラムの幅";
            slider.continuous=!left;
            slider.tag=left?19:3;
            [slider addTarget:self action:@selector(rightWidthChanged:) forControlEvents:UIControlEventValueChanged];
            slider.accessibilityValue=saved>0 ? [NSString stringWithFormat:@"%.0f pt",saved] : @"自動";
            UIStackView *stack=[[UIStackView alloc] initWithArrangedSubviews:@[label,slider]];
            stack.axis=UILayoutConstraintAxisVertical; stack.spacing=8;
            stack.translatesAutoresizingMaskIntoConstraints=NO;
            [cell.contentView addSubview:stack];
            UILayoutGuide *m=cell.contentView.layoutMarginsGuide;
            [NSLayoutConstraint activateConstraints:@[
                [stack.leadingAnchor constraintEqualToAnchor:m.leadingAnchor],
                [stack.trailingAnchor constraintEqualToAnchor:m.trailingAnchor],
                [stack.topAnchor constraintEqualToAnchor:m.topAnchor],
                [stack.bottomAnchor constraintEqualToAnchor:m.bottomAnchor],
                [slider.heightAnchor constraintGreaterThanOrEqualToConstant:32]
            ]];
            cell.selectionStyle=UITableViewCellSelectionStyleNone;
        } else cell.textLabel.text=left?@"標準幅（80pt）に戻す":@"自動幅に戻す";
    } else if (index.section==5) {
        cell.textLabel.text=@"広告カードを非表示";
        UISwitch *toggle=[UISwitch new]; toggle.tag=12;
        toggle.on=[XEPrefs() boolForKey:XEHidePromotedKey];
        [toggle addTarget:self action:@selector(toggleChanged:) forControlEvents:UIControlEventValueChanged];
        cell.accessoryView=toggle; cell.selectionStyle=UITableViewCellSelectionStyleNone;
    } else if (index.section==6) {
        cell.textLabel.text=@[@"設定をエクスポート",@"設定をインポート",@"設定を初期化"][index.row];
        if (index.row==2) cell.textLabel.textColor=UIColor.systemRedColor;
        else cell.accessoryType=UITableViewCellAccessoryDisclosureIndicator;
    } else if (index.section==4) {
        cell.textLabel.text=index.row==0 ? @"動画を保存" : @"原画質の画像を保存";
        UISwitch *toggle=[UISwitch new]; toggle.tag=10+index.row;
        toggle.on=[XEPrefs() boolForKey:index.row==0 ? XEVideoEnabledKey : XEImageEnabledKey];
        [toggle addTarget:self action:@selector(toggleChanged:) forControlEvents:UIControlEventValueChanged];
        cell.accessoryView=toggle; cell.selectionStyle=UITableViewCellSelectionStyleNone;
    } else if (index.row == 2) {
        cell.textLabel.text = @"リンク変換ツール";
        cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    } else {
        cell.textLabel.text=index.row==0 ? @"追跡パラメータを削除" : @"PC風レイアウト";
        UISwitch *toggle=[UISwitch new]; toggle.tag=index.row;
        toggle.on=[XEPrefs() boolForKey:index.row==0 ? XECleanKey : XELayoutKey];
        [toggle addTarget:self action:@selector(toggleChanged:) forControlEvents:UIControlEventValueChanged];
        if (index.row==1 && self.traitCollection.userInterfaceIdiom!=UIUserInterfaceIdiomPad) {
            cell.textLabel.text=@"PC風レイアウト（iPad専用）";
            toggle.enabled=NO; toggle.on=NO;
        }
        cell.accessoryView=toggle; cell.selectionStyle=UITableViewCellSelectionStyleNone;
    }
    return cell;
}
- (void)toggleChanged:(UISwitch *)sender {
    if (sender.tag>=100 && sender.tag<100+(NSInteger)XEExtraBoolKeys().count) {
        NSString *key=XEExtraBoolKeys()[sender.tag-100]; [XEPrefs() setBool:sender.on forKey:key];
        [self requestLayoutRefresh]; return;
    }
    NSString *key=sender.tag==10 ? XEVideoEnabledKey : sender.tag==11 ? XEImageEnabledKey : sender.tag==12 ? XEHidePromotedKey : sender.tag==0 ? XECleanKey : XELayoutKey;
    [XEPrefs() setBool:sender.on forKey:key];
    [self requestLayoutRefresh];
}
- (void)rightWidthChanged:(UISlider *)slider {
    CGFloat width=round(slider.value);
    [XEPrefs() setDouble:width forKey:slider.tag==19?XELeftWidthKey:XERightCustomWidthKey];
    UIView *parent=slider.superview;
    while (parent && ![parent isKindOfClass:UITableViewCell.class]) parent=parent.superview;
    UILabel *label=(UILabel *)[parent viewWithTag:10401];
    if ([label isKindOfClass:UILabel.class]) label.text=[NSString stringWithFormat:@"設定幅：%.0f pt",width];
    slider.accessibilityValue=[NSString stringWithFormat:@"%.0f pt",width];
    [self requestLayoutRefresh];
}
- (void)requestLayoutRefresh {
    XEApplyAppearance();
    XERefreshRunningVideoRates();
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes)
        if ([scene isKindOfClass:UIWindowScene.class])
            for (UIWindow *window in ((UIWindowScene *)scene).windows) {
                UIViewController *root=window.rootViewController;
                if (!root) continue;
                NSMutableArray<UIViewController *> *queue=[NSMutableArray arrayWithObject:root];
                for (NSUInteger i=0;i<queue.count && i<128;i++) {
                    UIViewController *vc=queue[i];
                    [vc.viewIfLoaded setNeedsLayout];
                    [queue addObjectsFromArray:vc.childViewControllers];
                }
            }
}
- (void)xeAvatarToggleChanged:(UISwitch *)sender {
    [XEPrefs() setBool:sender.on forKey:XEAvatarCustomEnabledKey];
    [self.tableView reloadData];
}
- (void)xeAvatarSliderChanged:(UISlider *)slider {
    if (!XEAvatarEnabled()) return;
    NSInteger size=lroundf(slider.value); slider.value=size;
    [XEPrefs() setInteger:size forKey:XEAvatarSizeKey];
    slider.accessibilityValue=[NSString stringWithFormat:@"%ld pt",(long)size];
    for (UITableViewCell *cell in self.tableView.visibleCells) if (cell.accessoryView==slider) cell.textLabel.text=slider.accessibilityValue;
}
- (void)tableView:(UITableView *)table didSelectRowAtIndexPath:(NSIndexPath *)index {
    [table deselectRowAtIndexPath:index animated:YES];
    if (self.page==XESettingsHome) {
        XESettingsController *child=[[XESettingsController alloc] initWithStyle:UITableViewStyleInsetGrouped];
        child.page=[self categoryAtIndex:index];
        [self.navigationController pushViewController:child animated:YES];
        return;
    }
    index=[self legacyIndex:index];
    if (index.section==30) {
        if (index.row==2) {
            [XEPrefs() removeObjectForKey:XEAvatarCustomEnabledKey];
            [XEPrefs() removeObjectForKey:XEAvatarSizeKey];
            [table reloadData];
        }
        return;
    }
    if (index.section==26) {
        if (index.row==2) {
            [XEPrefs() setObject:@"" forKey:XERegularFontKey];
            [XEPrefs() setObject:@"" forKey:XEBoldFontKey];
            [table reloadData];
            return;
        }
        self.fontKey=index.row==0?XERegularFontKey:XEBoldFontKey;
        UIFontPickerViewControllerConfiguration *config=[UIFontPickerViewControllerConfiguration new];
        config.includeFaces=YES;
        UIFontPickerViewController *picker=[[UIFontPickerViewController alloc] initWithConfiguration:config];
        picker.delegate=self;
        [self presentViewController:picker animated:YES completion:nil];
        return;
    }
    if (index.section==28) {
        [XEPrefs() setObject:XEPlayerRates()[index.row] forKey:XEPlayerRateKey];
        XERefreshRunningVideoRates();
        [table reloadData];
        return;
    }
    if (index.section==24) {
        [WebLoginViewController presentLoginFrom:(self.navigationController ?: self)];
        return;
    }
    if (index.section==14) {
        [XEPrefs() setInteger:85+index.row*5 forKey:XEFontKey]; [self requestLayoutRefresh]; [table reloadData];
    } else if (index.section==17 && index.row>0) {
        if (index.row==4) { for (NSString *key in XEColorKeys()) [XEPrefs() setInteger:-1 forKey:key]; [self requestLayoutRefresh]; [table reloadData]; return; }
        self.colorKey=XEColorKeys()[index.row-1];
        UIColorPickerViewController *picker=[UIColorPickerViewController new]; picker.delegate=self; picker.supportsAlpha=NO; picker.selectedColor=XEColorFromRGB([XEPrefs() integerForKey:self.colorKey]) ?: UIColor.systemBackgroundColor; [self presentViewController:picker animated:YES completion:nil];
    } else if (index.section==7 || index.section==8) {
        [XEPrefs() setInteger:index.row forKey:index.section==7 ? XEThemeKey : XEAccentKey];
        [self requestLayoutRefresh]; [table reloadData];
    } else if (index.section==9) {
        NSString *key=XENavOrder()[index.row]; NSMutableArray *hidden=[XENavHidden() mutableCopy];
        if ([hidden containsObject:key]) [hidden removeObject:key]; else [hidden addObject:key];
        [XEPrefs() setObject:hidden forKey:XENavHiddenKey]; [self requestLayoutRefresh]; [table reloadData];
    } else if (index.section==10) {
        [XEPrefs() removeObjectForKey:XENavOrderKey]; [XEPrefs() removeObjectForKey:XENavHiddenKey];
        [self requestLayoutRefresh]; [table reloadData];
    } else if (index.section==0) {
        [XEPrefs() setObject:XEDestinations()[index.row] forKey:XEDestinationKey];
        [table reloadData];
    } else if (index.section==2) {
        [XEPrefs() setInteger:XEVideoQualityValues()[index.row].integerValue forKey:XEVideoQualityKey];
        [table reloadData];
    } else if (index.section==19) {
        if (index.row==1) { [XEPrefs() setDouble:80 forKey:XELeftWidthKey]; [table reloadData]; [self requestLayoutRefresh]; }
    } else if (index.section==3) {
        if (index.row==1) {
            [XEPrefs() removeObjectForKey:XERightCustomWidthKey];
            [XEPrefs() setInteger:1 forKey:XERightSizeKey];
            [table reloadData];
            [self requestLayoutRefresh];
        }
    } else if (index.section==6) {
        if (index.row==0) [self exportSettingsFromCell:[table cellForRowAtIndexPath:[NSIndexPath indexPathForRow:0 inSection:0]]];
        else if (index.row==1) [self importSettings];
        else [self confirmReset];
    } else if (index.section==1 && index.row == 2) {
        UIAlertController *input=[UIAlertController alertControllerWithTitle:@"リンク変換ツール" message:@"ポストのURLを入力してください。" preferredStyle:UIAlertControllerStyleAlert];
        [input addTextFieldWithConfigurationHandler:^(UITextField *field) { field.placeholder=@"https://x.com/.../status/..."; field.keyboardType=UIKeyboardTypeURL; field.autocorrectionType=UITextAutocorrectionTypeNo; field.autocapitalizationType=UITextAutocapitalizationTypeNone; }];
        __weak UIAlertController *weakInput=input;
        [input addAction:[UIAlertAction actionWithTitle:@"変換" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
            NSString *sample=[weakInput.textFields.firstObject.text stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
            NSString *expected=XEConverted(sample);
            BOOL valid=XEKnownPostHost(sample)!=nil && sample.length<=8192 && expected.length>0;
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW,(int64_t)(0.4*NSEC_PER_SEC)),dispatch_get_main_queue(),^{
                if (!self.viewIfLoaded.window || self.presentedViewController) return;
                UIAlertController *alert=[UIAlertController alertControllerWithTitle:@"リンク変換のプレビュー" message:valid ? [NSString stringWithFormat:@"変換前\n%@\n\n変換後\n%@",sample,expected] : @"有効なポストURLを入力してください。" preferredStyle:UIAlertControllerStyleAlert];
                if (valid) [alert addAction:[UIAlertAction actionWithTitle:@"変換後のURLをコピー" style:UIAlertActionStyleDefault handler:^(UIAlertAction *a){ UIPasteboard.generalPasteboard.string=expected; }]];
                [alert addAction:[UIAlertAction actionWithTitle:@"閉じる" style:UIAlertActionStyleCancel handler:nil]];
                [self presentViewController:alert animated:YES completion:nil];
            });
        }]];
        [input addAction:[UIAlertAction actionWithTitle:@"キャンセル" style:UIAlertActionStyleCancel handler:nil]];
        [self presentViewController:input animated:YES completion:nil];
    }
}
- (void)fontPickerViewControllerDidPickFont:(UIFontPickerViewController *)picker {
    UIFontDescriptor *descriptor=picker.selectedFontDescriptor;
    NSString *name=descriptor?[UIFont fontWithDescriptor:descriptor size:17].fontName:nil;
    if (name.length && name.length<=256 && [@[XERegularFontKey,XEBoldFontKey] containsObject:self.fontKey]) {
        [XEPrefs() setObject:name forKey:self.fontKey];
        [self.tableView reloadData];
    }
    self.fontKey=nil;
    [picker dismissViewControllerAnimated:YES completion:nil];
}
- (void)fontPickerViewControllerDidCancel:(UIFontPickerViewController *)picker {
    self.fontKey=nil;
    [picker dismissViewControllerAnimated:YES completion:nil];
}
- (void)colorPickerViewControllerDidFinish:(UIColorPickerViewController *)picker {
    NSInteger rgb=XERGBFromColor(picker.selectedColor,self.traitCollection);
    if (rgb>=0 && [XEColorKeys() containsObject:self.colorKey]) { [XEPrefs() setInteger:rgb forKey:self.colorKey]; [XEPrefs() setBool:YES forKey:XECustomThemeKey]; [self requestLayoutRefresh]; [self.tableView reloadData]; }
    self.colorKey=nil;
}
- (BOOL)tableView:(UITableView *)table canEditRowAtIndexPath:(NSIndexPath *)index {
    return self.page==XESettingsNavigation && index.section==0;
}
- (UITableViewCellEditingStyle)tableView:(UITableView *)table editingStyleForRowAtIndexPath:(NSIndexPath *)index { return UITableViewCellEditingStyleNone; }
- (BOOL)tableView:(UITableView *)table shouldIndentWhileEditingRowAtIndexPath:(NSIndexPath *)index { return NO; }
- (BOOL)tableView:(UITableView *)table canMoveRowAtIndexPath:(NSIndexPath *)index { return self.page==XESettingsNavigation && index.section==0; }
- (NSIndexPath *)tableView:(UITableView *)table targetIndexPathForMoveFromRowAtIndexPath:(NSIndexPath *)source toProposedIndexPath:(NSIndexPath *)dest {
    return dest.section==0 ? dest : [NSIndexPath indexPathForRow:XENavOrder().count-1 inSection:0];
}
- (void)tableView:(UITableView *)table moveRowAtIndexPath:(NSIndexPath *)source toIndexPath:(NSIndexPath *)dest {
    if (self.page!=XESettingsNavigation || source.section!=0 || dest.section!=0) return;
    NSMutableArray *order=[XENavOrder() mutableCopy];
    if (source.row>=order.count || dest.row>=order.count) return;
    NSString *item=order[source.row]; [order removeObjectAtIndex:source.row]; [order insertObject:item atIndex:dest.row];
    [XEPrefs() setObject:order forKey:XENavOrderKey]; [self requestLayoutRefresh];
}
- (void)backupMessage:(NSString *)message {
    UIAlertController *alert=[UIAlertController alertControllerWithTitle:@"設定の管理" message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleCancel handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}
- (void)exportSettingsFromCell:(UITableViewCell *)cell {
    NSDictionary *snapshot=XEBackupSnapshot();
    if (!XEBackupValid(snapshot)) { [self backupMessage:@"設定の形式が正しくありません。"]; return; }
    NSError *error=nil;
    NSData *data=[NSJSONSerialization dataWithJSONObject:snapshot options:NSJSONWritingPrettyPrinted|NSJSONWritingSortedKeys error:&error];
    NSURL *directory=[[NSURL fileURLWithPath:NSTemporaryDirectory() isDirectory:YES] URLByAppendingPathComponent:NSUUID.UUID.UUIDString isDirectory:YES];
    NSFileManager *fm=NSFileManager.defaultManager;
    NSURL *file=[directory URLByAppendingPathComponent:@"XEnhanced-Settings.json"];
    if (!data || ![fm createDirectoryAtURL:directory withIntermediateDirectories:YES attributes:nil error:&error] ||
        ![data writeToURL:file options:NSDataWritingAtomic error:&error]) {
        [fm removeItemAtURL:directory error:nil];
        [self backupMessage:@"バックアップファイルを作成できませんでした。"]; return;
    }
    UIActivityViewController *share=[[UIActivityViewController alloc] initWithActivityItems:@[file] applicationActivities:nil];
    UIPopoverPresentationController *popover=share.popoverPresentationController;
    popover.sourceView=cell ?: self.view;
    popover.sourceRect=popover.sourceView.bounds;
    share.completionWithItemsHandler=^(UIActivityType type, BOOL completed, NSArray *items, NSError *shareError) {
        (void)type; (void)completed; (void)items; (void)shareError;
        [NSFileManager.defaultManager removeItemAtURL:directory error:nil];
    };
    [self presentViewController:share animated:YES completion:nil];
}
- (void)importSettings {
    UIDocumentPickerViewController *picker=[[UIDocumentPickerViewController alloc] initForOpeningContentTypes:@[UTTypeJSON] asCopy:YES];
    picker.delegate=self;
    picker.allowsMultipleSelection=NO;
    [self presentViewController:picker animated:YES completion:nil];
}
- (void)documentPicker:(UIDocumentPickerViewController *)controller didPickDocumentsAtURLs:(NSArray<NSURL *> *)urls {
    (void)controller;
    NSURL *url=urls.firstObject;
    if (!url.isFileURL) return;
    BOOL access=[url startAccessingSecurityScopedResource];
    NSError *error=nil;
    NSFileHandle *handle=[NSFileHandle fileHandleForReadingFromURL:url error:&error];
    NSData *data=[handle readDataUpToLength:16385 error:&error];
    [handle closeAndReturnError:nil];
    if (access) [url stopAccessingSecurityScopedResource];
    id object=(!error && data.length>0 && data.length<=16384) ? [NSJSONSerialization JSONObjectWithData:data options:0 error:nil] : nil;
    BOOL valid=XEBackupValid(object);
    dispatch_async(dispatch_get_main_queue(),^{
        if (!valid) { [self backupMessage:@"XEnhancedの有効なバックアップを選択してください（最大16KB）。"]; return; }
        NSDictionary *prefs=object[@"preferences"];
        UIAlertController *confirm=[UIAlertController alertControllerWithTitle:@"設定を復元" message:@"現在のXEnhanced設定を上書きします。" preferredStyle:UIAlertControllerStyleAlert];
        [confirm addAction:[UIAlertAction actionWithTitle:@"キャンセル" style:UIAlertActionStyleCancel handler:nil]];
        [confirm addAction:[UIAlertAction actionWithTitle:@"復元" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
            (void)action; XEBackupApply(prefs); [self.tableView reloadData]; [self requestLayoutRefresh];
        }]];
        [self presentViewController:confirm animated:YES completion:nil];
    });
}
- (void)confirmReset {
    UIAlertController *confirm=[UIAlertController alertControllerWithTitle:@"設定を初期化" message:@"XEnhancedの設定を初期値に戻します。Xのログイン状態は変更しません。" preferredStyle:UIAlertControllerStyleAlert];
    [confirm addAction:[UIAlertAction actionWithTitle:@"キャンセル" style:UIAlertActionStyleCancel handler:nil]];
    [confirm addAction:[UIAlertAction actionWithTitle:@"初期化" style:UIAlertActionStyleDestructive handler:^(UIAlertAction *action) {
        (void)action; XEBackupApply(XEBackupDefaults());
        [XEPrefs() removeObjectForKey:XEAvatarCustomEnabledKey];
        [XEPrefs() removeObjectForKey:XEAvatarSizeKey];
        [self.tableView reloadData]; [self requestLayoutRefresh];
    }]];
    [self presentViewController:confirm animated:YES completion:nil];
}

@end

static UIViewController *XETop(UIViewController *vc) {
    while (vc.presentedViewController && !vc.presentedViewController.isBeingDismissed) vc=vc.presentedViewController;
    return vc;
}
static BOOL XEInstanceOfNamedClass(id value, NSString *name) {
    Class cls=NSClassFromString(name); return cls && [value isKindOfClass:cls];
}
static void XEShowSettings(UIViewController *vc) {
    UIWindow *window=vc.viewIfLoaded.window;
    if (!window) { XESettingsReport=@"no window"; return; }
    UIViewController *top=XETop(window.rootViewController);
    if (!top || top.presentedViewController || ([top isKindOfClass:UINavigationController.class] &&
        [((UINavigationController *)top).topViewController isKindOfClass:XESettingsController.class])) {
        XESettingsReport=@"presenter busy or already open"; return;
    }
    XESettingsController *settings=[[XESettingsController alloc] initWithStyle:UITableViewStyleInsetGrouped];
    UINavigationController *nav=[[UINavigationController alloc] initWithRootViewController:settings];
    nav.navigationBar.prefersLargeTitles=YES;
    nav.modalPresentationStyle=UIModalPresentationFormSheet;
    XESettingsReport=@"present requested";
    [top presentViewController:nav animated:YES completion:^{ XESettingsReport=@"presented"; }];
}

// 既存の X タブビューを再配置する。重複するナビゲーションボタンを作ったり、
// 外部 URL を呼んだり、タブのアクションを置き換えたり、ビューを別の親へ移したりしない。
@protocol XENativeSplit <NSObject>
- (UIViewController *)contentViewController;
- (UIViewController *)tabBarViewController;
- (BOOL)isDashOpen;
- (BOOL)isDashTransitioning;
@end
@protocol XENativeTabBar <NSObject>
- (NSArray *)tabViews;
@end
@protocol XENativeTabEntry <NSObject>
- (UIView *)tabView;
@end
@protocol XENativeTabMetadata <NSObject>
- (NSString *)title;
- (NSString *)imageName;
- (NSString *)scribePage;
- (UIImageView *)imageView;
@end
@protocol XENativeComposeOwner <NSObject>
- (UIView *)floatingActionButton;
@end

static NSString *XEString(id v) {
    return [v isKindOfClass:NSString.class] ? v : @"";
}
static NSString *XETabTitle(UIView *tab) {
    return [tab respondsToSelector:@selector(title)] ?
        XEString([(id<XENativeTabMetadata>)tab title]) : @"";
}
static BOOL XEProfileTab(UIView *tab) {
    NSString *title=XETabTitle(tab).lowercaseString;
    NSString *image=[tab respondsToSelector:@selector(imageName)] ?
        XEString([(id<XENativeTabMetadata>)tab imageName]).lowercaseString : @"";
    NSString *page=[tab respondsToSelector:@selector(scribePage)] ?
        XEString([(id<XENativeTabMetadata>)tab scribePage]).lowercaseString : @"";
    NSString *a=XEString(tab.accessibilityLabel).lowercaseString;
    NSSet *names=[NSSet setWithArray:@[@"profile",@"account",@"my profile",@"accounts",
        @"プロフィール",@"アカウント",@"自分のプロフィール"]];
    return [names containsObject:title] || [names containsObject:a] ||
        [names containsObject:page] || [image containsString:@"avatar"] ||
        [image isEqualToString:@"iconprofile"] || [image isEqualToString:@"icon_profile"];
}
static BOOL XEBookmarkNavigationName(NSString *name) {
    if (!name.length) return NO;
    NSString *trimmed=[name stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    NSString *label=[[trimmed componentsSeparatedByCharactersInSet:
        [NSCharacterSet characterSetWithCharactersInString:@",、"]].firstObject lowercaseString];
    label=[label stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
    if ([label isEqualToString:@"bookmark"] || [label isEqualToString:@"bookmarks"] ||
        [label isEqualToString:@"ブックマーク"]) return YES;
    if (![label containsString:@"bookmark"]) return NO;

    static NSRegularExpression *camelCase;
    static NSCharacterSet *separators;
    static NSSet<NSString *> *modifiers;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        camelCase=[NSRegularExpression regularExpressionWithPattern:@"([a-z0-9])([A-Z])" options:0 error:nil];
        separators=NSCharacterSet.alphanumericCharacterSet.invertedSet;
        modifiers=[NSSet setWithArray:@[@"icon",@"icons",@"tab",@"app",@"nav",@"navigation",@"sidebar",
            @"core",@"entry",@"screen",@"button",@"stroke",@"fill",@"filled",@"outline",@"solid",@"selected",@"unselected",
            @"active",@"inactive",@"16",@"20",@"24",@"28",@"32"]];
    });
    NSString *asset=[camelCase stringByReplacingMatchesInString:trimmed options:0
        range:NSMakeRange(0,trimmed.length) withTemplate:@"$1_$2"].lowercaseString;
    if ([@[@"iconbookmark",@"iconbookmarks"] containsObject:asset]) return YES;
    BOOL bookmark=NO;
    for (NSString *part in [asset componentsSeparatedByCharactersInSet:separators]) {
        if (!part.length) continue;
        if ([part isEqualToString:@"bookmark"] || [part isEqualToString:@"bookmarks"]) {
            bookmark=YES;
        } else if (![modifiers containsObject:part]) {
            return NO;
        }
    }
    return bookmark;
}

static NSString *XEIconNameFromPanel(UIView *tab) {
    SEL panelSelector=NSSelectorFromString(@"panelID");
    Method getter=class_getInstanceMethod(object_getClass(tab),panelSelector);
    if (!getter || method_getNumberOfArguments(getter)!=2) return nil;
    char returnType[16]={0};
    method_getReturnType(getter,returnType,sizeof(returnType));
    if (strcmp(returnType,@encode(long long))!=0) return nil;
    Class identity=NSClassFromString(@"T1PanelIdentity");
    Class meta=identity?object_getClass(identity):Nil;
    SEL selector=NSSelectorFromString(@"iconImageNameForPanelID:");
    if (!XEHasObjectReturn(meta,selector,3)) return nil;
    Method method=class_getInstanceMethod(meta,selector);
    if (!XEArgumentMatches(method,2,"q")) return nil;
    long long panel=((long long (*)(id,SEL))method_getImplementation(getter))(tab,panelSelector);
    id icon=((id (*)(id,SEL,long long))method_getImplementation(method))(identity,selector,panel);
    return [icon isKindOfClass:NSString.class]?icon:nil;
}

// カスタマイズは明確なネイティブナビゲーションメタデータだけに限定し、不明なタブはそのままにする。
static NSString *XENavKind(UIView *tab) {
    if (!tab || XEProfileTab(tab)) return nil;
    NSString *rawTitle=XETabTitle(tab);
    NSString *title=rawTitle.lowercaseString;
    NSString *rawPage=[tab respondsToSelector:@selector(scribePage)]?XEString([(id<XENativeTabMetadata>)tab scribePage]):@"";
    NSString *page=rawPage.lowercaseString;
    NSString *rawImage=[tab respondsToSelector:@selector(imageName)]?XEString([(id<XENativeTabMetadata>)tab imageName]):@"";
    NSString *image=rawImage.lowercaseString;
    NSString *access=XEString(tab.accessibilityLabel).lowercaseString;
    NSArray *aliases=@[@[@"search",@"explore",@"guide",@"検索",@"話題を検索"],@[@"notifications",@"notification",@"通知"],@[@"messages",@"message",@"dm",@"direct_messages",@"メッセージ",@"チャット"],@[@"bookmarks",@"bookmark",@"ブックマーク"],@[@"lists",@"list",@"リスト"],@[@"communities",@"community",@"コミュニティ"],@[@"grok"],@[@"premium",@"twitter_blue",@"プレミアム"],@[@"spaces",@"space",@"スペース"],@[@"jobs",@"求人"]];
    NSMutableSet *matches=[NSMutableSet set];
    for (NSUInteger i=0;i<aliases.count;i++) {
        for (NSString *name in aliases[i]) {
            if ([title isEqual:name] || [page isEqual:name] || [access isEqual:name] ||
                [image isEqual:name] || [image isEqual:[@"icon_" stringByAppendingString:name]] || [image isEqual:[@"icon" stringByAppendingString:name]]) [matches addObject:XENavIDs()[i]];
        }
    }
    if (XEBookmarkNavigationName(rawTitle) || XEBookmarkNavigationName(rawPage) ||
        XEBookmarkNavigationName(rawImage) || XEBookmarkNavigationName(tab.accessibilityLabel) ||
        XEBookmarkNavigationName(tab.accessibilityIdentifier) ||
        (!matches.count && XEBookmarkNavigationName(XEIconNameFromPanel(tab))))
        [matches addObject:@"bookmarks"];
    return matches.count==1 ? matches.anyObject : nil;
}
static void XECollectTitleLabels(UIView *view, NSString *title, NSMutableArray<UILabel *> *out) {
    for (UIView *child in view.subviews) {
        if ([child isKindOfClass:UILabel.class] && title.length &&
            [((UILabel *)child).text isEqualToString:title]) [out addObject:(UILabel *)child];
        XECollectTitleLabels(child,title,out);
    }
}


@interface XERailState : NSObject <UIGestureRecognizerDelegate>
@property(nonatomic,weak) UIViewController *owner;
@property(nonatomic,weak) UIViewController *tabController;
@property(nonatomic,weak) UIView *content;
@property(nonatomic,weak) UIView *bar;
@property(nonatomic,weak) UIView *common;
@property(nonatomic) BOOL busy;
@property(nonatomic) BOOL refreshQueued;
@property(nonatomic) NSUInteger refreshFailures;
@property(nonatomic,weak) UIView *tabParent;
@property(nonatomic) CGRect originalContent;
@property(nonatomic) CGRect originalBar;
@property(nonatomic) CGRect originalParent;
@property(nonatomic) CGRect appliedContent;
@property(nonatomic) CGRect appliedBar;
@property(nonatomic) CGRect appliedParent;
@property(nonatomic) BOOL applied;
@property(nonatomic) BOOL nativeTabsOnly;
@property(nonatomic) BOOL parentAdjusted;
@property(nonatomic,strong) NSArray<UIView *> *wrappers;
@property(nonatomic,strong) NSArray<NSValue *> *wrapperOriginals;
@property(nonatomic,strong) NSArray<NSValue *> *wrapperApplied;
@property(nonatomic,strong) NSArray<UIView *> *tabs;
@property(nonatomic,strong) NSMapTable<UIView *, NSArray<NSNumber *> *> *navHiddenAlpha;
@property(nonatomic,strong) NSArray<NSValue *> *originalTabFrames;
@property(nonatomic,strong) NSArray<NSValue *> *appliedTabFrames;
@property(nonatomic,strong) NSArray<UIView *> *innerViews;
@property(nonatomic,strong) NSArray<NSValue *> *innerOriginals;
@property(nonatomic,strong) NSArray<NSValue *> *innerApplied;
@property(nonatomic,strong) NSArray<UIView *> *watchedViews;
@property(nonatomic,strong) NSHashTable<UIScrollView *> *pinnedScrolls;
@property(nonatomic,strong) UIButton *settings;
@property(nonatomic,strong) UIButton *profileButton;
@property(nonatomic,strong) UIView *fixedRail;
@property(nonatomic,strong) NSArray<UIButton *> *fixedTabs;
@property(nonatomic,weak) UIButton *fixedAccountButton;
@property(nonatomic,strong) NSArray<NSNumber *> *fixedIndices;
- (void)selectFixedTab:(UIButton *)sender;
@property(nonatomic,weak) UIView *accountAvatar;
@property(nonatomic) NSTimeInterval lastProfileTap;
@property(nonatomic) NSTimeInterval lastAccountTap;
@property(nonatomic) NSTimeInterval lastSettingsTap;
@property(nonatomic,strong) UITapGestureRecognizer *settingsTap;
@property(nonatomic) BOOL rightReady;
@property(nonatomic) BOOL rightLayoutBusy;
@property(nonatomic) BOOL rightCenterAdjusted;
@property(nonatomic) BOOL rightDetailOnly;
@property(nonatomic) CGRect rightAppliedCenter;
@property(nonatomic,weak) UIView *clippedPrimaryView;
@property(nonatomic) BOOL originalPrimaryClips;
@property(nonatomic) BOOL primaryClipApplied;
@property(nonatomic) NSUInteger rightGeneration;
@property(nonatomic) BOOL dashSuspended;
@property(nonatomic) BOOL dashOverlayActive;
@property(nonatomic) BOOL dashOverlayBusy;
@property(nonatomic,strong) NSMapTable<UIView *, NSValue *> *dashClosedFrames;
@property(nonatomic,weak) UIView *dashClosedRoot;
@property(nonatomic) CGRect dashClosedBounds;
@property(nonatomic,weak) UIView *dashMovedContent;
@property(nonatomic,weak) UIView *dashMovedMenu;
@property(nonatomic,weak) UIView *dashOverlayParent;
@property(nonatomic) CGRect dashNativeContentFrame;
@property(nonatomic) CGRect dashNativeMenuFrame;
@property(nonatomic) CGRect dashAppliedContentFrame;
@property(nonatomic) CGRect dashAppliedMenuFrame;
@property(nonatomic) NSUInteger dashNativeMenuIndex;
@property(nonatomic) BOOL dashChangedOrder;
@property(nonatomic) BOOL dashBarInteraction;
@property(nonatomic) BOOL dashRailMasked;
@property(nonatomic) BOOL dashBarWasHidden;
@property(nonatomic,strong) NSMapTable<UINavigationItem *, NSArray<UIBarButtonItem *> *> *avatarOriginals;
@property(nonatomic,strong) NSMapTable<UINavigationItem *, NSArray<UIBarButtonItem *> *> *avatarApplied;
@property(nonatomic,strong) NSMapTable<UIView *, NSNumber *> *avatarHiddenViews;
@property(nonatomic,strong) NSHashTable<UINavigationBar *> *avatarBars;
@property(nonatomic) BOOL avatarBusy;
@property(nonatomic) NSUInteger avatarRemoved;
@property(nonatomic,weak) UIViewController *rightHost;
@property(nonatomic,strong) UIViewController *rightGuide;
@property(nonatomic,strong) UIView *rightPanel;
@property(nonatomic,strong) UIView *rightDivider;
@property(nonatomic,strong) UIButton *rightSwitcher;
@property(nonatomic,strong) UIButton *rightCollapse;
@property(nonatomic) BOOL rightCollapseApplied;
@property(nonatomic,strong) UIViewController *rightAlternate;
@property(nonatomic,copy) NSString *rightSelection;
@property(nonatomic) NSUInteger rightSwitchGeneration;
@property(nonatomic,strong) NSHashTable<UIImageView *> *railGlyphs;
@property(nonatomic) CGFloat rightDragStart;
@property(nonatomic) BOOL rightDragging;
@property(nonatomic,strong) UIButton *rightCompose;
@property(nonatomic,weak) UIView *composeSource;
@property(nonatomic,weak) UIControl *composeControl;
@property(nonatomic) UIControlEvents composeEvent;
@property(nonatomic) CGFloat composeAlpha;
@property(nonatomic,weak) id guideEntry;
@property(nonatomic) BOOL guideAttempted;
@property(nonatomic) BOOL guideQueued;
@property(nonatomic,strong) NSMapTable<UILabel *, NSNumber *> *labelHidden;
@property(nonatomic,weak) UIView *compose;
@property(nonatomic) CGRect originalCompose;
@property(nonatomic) CGRect appliedCompose;
@property(nonatomic) BOOL composeAdjusted;
@property(nonatomic,strong) UIButton *fixedCompose;
@property(nonatomic,weak) UIView *fixedComposeSource;
@property(nonatomic,weak) UIControl *fixedComposeControl;
@property(nonatomic,weak) UIViewController *fixedComposeOwner;
@property(nonatomic) UIControlEvents fixedComposeEvent;
@property(nonatomic) CGFloat fixedComposeAlpha;
@property(nonatomic) BOOL fixedComposeAccessibility;
- (void)activateFixedCompose:(UIButton *)sender;
@end
// ネイティブ UI コマンドのみ。実際のレシーバとシグネチャを実行時に確認する。
static BOOL XEValidVoidCommand(id target, SEL action) {
    if (!target || !action) return NO;
    Method m=class_getInstanceMethod(object_getClass(target),action);
    char result[8]={0};
    if (m) method_getReturnType(m,result,sizeof(result));
    return m && method_getNumberOfArguments(m)==2 && result[0]=='v';
}
static id XECommandReceiver(XERailState *s, SEL action) {
    // split の所有者とその containment チェーンがアプリのキーコマンドを所有する。
    for (UIViewController *vc=s.owner; vc; vc=vc.parentViewController)
        if (XEValidVoidCommand(vc,action)) return vc;
    if (XEValidVoidCommand(s.tabController,action)) return s.tabController;
    return nil;
}
static BOOL XEAccountCommandAllowed(id receiver) {
    SEL action=NSSelectorFromString(@"private_canHandleAccountSwitchingCommands");
    Method m=receiver ? class_getInstanceMethod(object_getClass(receiver),action):NULL;
    if (!m) return YES;
    char type[8]={0}; method_getReturnType(m,type,sizeof(type));
    if (method_getNumberOfArguments(m)!=2 || (type[0]!='B' && type[0]!='c')) return NO;
    return ((BOOL (*)(id,SEL))[receiver methodForSelector:action])(receiver,action);
}
static BOOL XERailActionReady(XERailState *s) {
    UIWindow *window=s.common.window;
    return s.applied && !s.dashSuspended && window && s.owner.viewIfLoaded.window==window &&
        !window.rootViewController.presentedViewController && !s.owner.presentedViewController;
}
@implementation XERailState
- (void)showProfile:(id)sender {
    (void)sender;
    if (!XERailActionReady(self)) { XEProfileReport=@"native profile: unavailable"; return; }
    SEL action=NSSelectorFromString(@"handleProfilePanelKeyCommand");
    id receiver=XECommandReceiver(self,action);
    if (!receiver) { XEProfileReport=@"native profile: command not found"; return; }
    NSTimeInterval now=NSProcessInfo.processInfo.systemUptime;
    if (self.lastProfileTap>0 && now-self.lastProfileTap<0.6) return;
    self.lastProfileTap=now;
    XEProfileReport=[NSString stringWithFormat:@"native profile: dispatched to %@",NSStringFromClass([receiver class])];
    ((void (*)(id,SEL))[receiver methodForSelector:action])(receiver,action);
}
- (void)showAccounts:(id)sender {
    (void)sender;
    if (!XERailActionReady(self)) { XEAccountReport=@"native account list: unavailable"; return; }
    SEL action=NSSelectorFromString(@"handleAccountListKeyCommand");
    id receiver=XECommandReceiver(self,action);
    if (!receiver || !XEAccountCommandAllowed(receiver)) {
        XEAccountReport=@"native account list: command unavailable"; return;
    }
    NSTimeInterval now=NSProcessInfo.processInfo.systemUptime;
    if (self.lastAccountTap>0 && now-self.lastAccountTap<0.6) return;
    self.lastAccountTap=now;
    XEAccountReport=[NSString stringWithFormat:@"native account list: dispatched to %@",NSStringFromClass([receiver class])];
    ((void (*)(id,SEL))[receiver methodForSelector:action])(receiver,action);
}
- (void)showSettings:(UIButton *)sender {
    // アプリ自身の設定キーボードコマンドアクションを呼び出す。
    // これはユーザーが起動するネイティブなナビゲーション経路であり、新しい設定 UI ではない。
    UIViewController *owner=self.owner;
    UIWindow *window=sender.window;
    if (!owner || !window || owner.viewIfLoaded.window!=window || !self.applied || self.dashSuspended) {
        XESettingsReport=@"native settings: owner unavailable"; return;
    }
    if (window.rootViewController.presentedViewController || owner.presentedViewController) {
        XESettingsReport=@"native settings: presenter busy"; return;
    }
    SEL action=NSSelectorFromString(@"handleSettingsKeyCommand");
    Method m=class_getInstanceMethod(object_getClass(owner),action);
    char result[8]={0};
    if (m) method_getReturnType(m,result,sizeof(result));
    if (!m || method_getNumberOfArguments(m)!=2 || result[0]!='v') {
        XESettingsReport=@"native settings: action unavailable"; return;
    }
    // selector がある場合は、アプリ自身の利用可否チェックを尊重する。
    SEL can=NSSelectorFromString(@"private_canHandleSettingsKeyCommand");
    Method check=class_getInstanceMethod(object_getClass(owner),can);
    char checkResult[8]={0};
    if (check) method_getReturnType(check,checkResult,sizeof(checkResult));
    if (check && method_getNumberOfArguments(check)==2 &&
        (checkResult[0]=='B' || checkResult[0]=='c') &&
        !((BOOL (*)(id,SEL))[owner methodForSelector:can])(owner,can)) {
        XESettingsReport=@"native settings: unavailable in current screen"; return;
    }
    NSTimeInterval now=NSProcessInfo.processInfo.systemUptime;
    if (self.lastSettingsTap>0 && now-self.lastSettingsTap<0.75) return;
    self.lastSettingsTap=now;
    XESettingsReport=@"native settings: action dispatched";
    ((void (*)(id,SEL))[owner methodForSelector:action])(owner,action);
}
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gesture shouldReceiveTouch:(UITouch *)touch {
    if (gesture!=self.settingsTap || !XERailActionReady(self)) return NO;
    if (touch.window!=self.common.window ||
        !CGRectContainsPoint(self.appliedBar,[touch locationInView:self.common])) return NO;
    UIView *settings=self.settings, *profile=self.profileButton, *avatar=self.accountAvatar;
    if (settings.window && !settings.hidden && settings.alpha>=0.1 &&
        CGRectContainsPoint(settings.bounds,[touch locationInView:settings])) return YES;
    if (profile.window && !profile.hidden && profile.alpha>=0.1 && profile.userInteractionEnabled &&
        CGRectContainsPoint(profile.bounds,[touch locationInView:profile])) return YES;
    if (!self.fixedRail.superview && avatar.window && !avatar.hidden && avatar.alpha>=0.1 && !self.bar.hidden &&
        CGRectContainsPoint(avatar.bounds,[touch locationInView:avatar])) {
        id receiver=XECommandReceiver(self,NSSelectorFromString(@"handleAccountListKeyCommand"));
        // ネイティブのアカウント一覧が使えない場合は、元のタブにタップを処理させる。
        return receiver && XEAccountCommandAllowed(receiver);
    }
    return NO;
}
- (void)settingsTapAction:(UITapGestureRecognizer *)gesture {
    if (gesture.state!=UIGestureRecognizerStateRecognized || !XERailActionReady(self) ||
        !CGRectContainsPoint(self.appliedBar,[gesture locationInView:self.common])) return;
    UIView *settings=self.settings, *profile=self.profileButton, *avatar=self.accountAvatar;
    if (settings.window && !settings.hidden && CGRectContainsPoint(settings.bounds,[gesture locationInView:settings])) {
        [self showSettings:self.settings]; return;
    }
    if (profile.window && !profile.hidden && CGRectContainsPoint(profile.bounds,[gesture locationInView:profile])) {
        [self showProfile:profile]; return;
    }
    if (avatar.window && !avatar.hidden && CGRectContainsPoint(avatar.bounds,[gesture locationInView:avatar]))
        [self showAccounts:avatar];
}
- (void)selectFixedTab:(UIButton *)sender {
    if (!XERailActionReady(self) || ![self.fixedTabs containsObject:sender]) return;
    // The bottom avatar opens the native account list, not the profile tab.
    if (sender==self.fixedAccountButton) {
        [self showAccounts:sender];
        NSLog(@"[XEnhanced] %@",XEAccountReport);
        return;
    }
    SEL sel=NSSelectorFromString(@"selectTabAtIndex:");
    id receiver=self.tabController;
    Method m=receiver?class_getInstanceMethod(object_getClass(receiver),sel):NULL;
    char ret[8]={0}, arg[8]={0};
    if (!m || method_getNumberOfArguments(m)!=3) return;
    method_getReturnType(m,ret,sizeof(ret)); method_getArgumentType(m,2,arg,sizeof(arg));
    if (ret[0]!='v' || (arg[0]!='Q' && arg[0]!='q')) return;
    ((void (*)(id,SEL,NSUInteger))[receiver methodForSelector:sel])(receiver,sel,(NSUInteger)sender.tag);
}
- (void)activateFixedCompose:(UIButton *)sender {
    UIControl *control=self.fixedComposeControl;
    if (sender!=self.fixedCompose || !self.applied || self.dashSuspended ||
        !control.enabled || control.window!=sender.window || !sender.window || !self.fixedComposeEvent ||
        self.fixedComposeSource.hidden) return;
    [control sendActionsForControlEvents:self.fixedComposeEvent];
}
- (void)post:(UIButton *)sender {
    (void)sender;
    UIControl *control=self.composeControl;
    if (control.window==self.rightCompose.window && control.window && control.enabled && self.composeEvent)
        [control sendActionsForControlEvents:self.composeEvent];
}
@end

static char XERailKey, XETabRailKey, XEGestureKey, XERetryKey, XEWatchedKey, XERightKey, XERightPanelKey, XEPrimaryColumnKey;
@interface XEWeakRail : NSObject
@property(nonatomic,weak) XERailState *state;
@end
@implementation XEWeakRail
@end
static void XEEnforceRailFrames(XERailState *s);
static void XENativeRail(UIViewController *owner);
static BOOL XEDashActive(UIViewController *owner) {
    return ([owner respondsToSelector:@selector(isDashOpen)] && [(id<XENativeSplit>)owner isDashOpen]) ||
           ([owner respondsToSelector:@selector(isDashTransitioning)] && [(id<XENativeSplit>)owner isDashTransitioning]);
}
static void XEScheduleRailRefresh(XERailState *s);
static void XEUpdateRight(XERailState *s);
static void XERestoreRight(XERailState *s);
static void XEUpdateAvatar(XERailState *s);
static void XERestoreAvatar(XERailState *s);
static void XEBringSettings(XERailState *s);
static void XEFixedRailUpdate(XERailState *s);
static void XEAnchorNativeCompose(XERailState *s);
static UINavigationController *XEPrimaryNav(XERailState *s);
static UIControl *XEComposeControl(UIView *v, UIControlEvents *event, NSUInteger depth);
static void XERestoreRailGlyphs(XERailState *s);
static void XERightSwitchRemove(XERailState *s);
static void XERestoreRightCompose(XERailState *s);
static void XERestorePrimaryClip(XERailState *s);
static void XELayoutRight(XERailState *s);
static void XEApplyCenterFrame(XERailState *s);
static void XERestoreRightCenter(XERailState *s);
static BOOL XENativeExtendedPaneVisible(UIViewController *owner);
static BOOL XEIsPostView(UIView *v);
static void XEDashCaptureClosed(XERailState *s);
static BOOL XEDashOverlay(XERailState *s);
static void XEDashRestoreOverlay(XERailState *s);
static void XEWatchLayout(UIView *view, XERailState *s) {
    if (!view) return;
    XEWeakRail *box=[XEWeakRail new]; box.state=s;
    objc_setAssociatedObject(view,&XEWatchedKey,box,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    Class cls=object_getClass(view);
    static NSMutableSet<NSString *> *classes;
    if (!classes) classes=[NSMutableSet new];
    NSString *name=NSStringFromClass(cls);
    // UIKit の汎用 UIView や window レイアウトをグローバルにフックしない。
    if ([classes containsObject:name] || cls==UIView.class || cls==UIWindow.class ||
        [name hasPrefix:@"UI"] || [name hasPrefix:@"_UI"]) return;
    SEL sel=@selector(layoutSubviews);
    Method m=class_getInstanceMethod(cls,sel);
    if (!m || method_getNumberOfArguments(m)!=2) return;
    IMP old=method_getImplementation(m);
    IMP replacement=imp_implementationWithBlock(^(UIView *v) {
        ((void (*)(id,SEL))old)(v,sel);
        XEWeakRail *current=objc_getAssociatedObject(v,&XEWatchedKey);
        XERailState *state=current.state;
        if (state.applied && !state.busy && NSThread.isMainThread) {
            XEEnforceRailFrames(state);
        }
    });
    if (!class_addMethod(cls,sel,replacement,method_getTypeEncoding(m)))
        method_setImplementation(class_getInstanceMethod(cls,sel),replacement);
    [classes addObject:name]; XEViewLayoutHooks++;
}
static char XERailScrollStateKey;
static NSHashTable<XERailState *> *XEPinnedRails;
static void XEPinRailScroll(UIView *view) {
    if (![view isKindOfClass:UIScrollView.class]) return;
    UIScrollView *scroll=(UIScrollView *)view;
    if (!objc_getAssociatedObject(scroll,&XERailScrollStateKey)) {
        objc_setAssociatedObject(scroll,&XERailScrollStateKey,@[@(scroll.scrollEnabled),@(scroll.bounces),[NSValue valueWithCGPoint:scroll.contentOffset],@(scroll.contentInsetAdjustmentBehavior)],OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    if (scroll.scrollEnabled) scroll.scrollEnabled=NO;
    if (scroll.bounces) scroll.bounces=NO;
    if (scroll.contentInsetAdjustmentBehavior!=UIScrollViewContentInsetAdjustmentNever) scroll.contentInsetAdjustmentBehavior=UIScrollViewContentInsetAdjustmentNever;
    UIEdgeInsets inset=scroll.adjustedContentInset;
    CGPoint target=CGPointMake(-inset.left,-inset.top);
    if (fabs(scroll.contentOffset.x-target.x)>0.5 || fabs(scroll.contentOffset.y-target.y)>0.5) [scroll setContentOffset:target animated:NO];
}
static void XERestorePinnedScroll(UIScrollView *scroll) {
    NSArray *record=objc_getAssociatedObject(scroll,&XERailScrollStateKey);
    if (!record) return;
    objc_setAssociatedObject(scroll,&XERailScrollStateKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    scroll.scrollEnabled=[record[0] boolValue]; scroll.bounces=[record[1] boolValue];
    if (record.count>3) scroll.contentInsetAdjustmentBehavior=[record[3] integerValue];
    [scroll setContentOffset:[record[2] CGPointValue] animated:NO];
}
static void XEPinRailTree(XERailState *s) {
    if (!s.bar || !s.applied) return;
    if (!s.pinnedScrolls) s.pinnedScrolls=[NSHashTable weakObjectsHashTable];
    for (UIScrollView *scroll in s.pinnedScrolls.allObjects) {
        if (scroll!=s.bar && ![scroll isDescendantOfView:s.bar]) { XERestorePinnedScroll(scroll); [s.pinnedScrolls removeObject:scroll]; }
    }
    NSMutableArray<UIView *> *queue=[NSMutableArray arrayWithObject:s.bar];
    for (NSUInteger i=0;i<queue.count && i<256;i++) {
        UIView *v=queue[i];
        if ([v isKindOfClass:UIScrollView.class]) { [s.pinnedScrolls addObject:(UIScrollView *)v]; XEPinRailScroll(v); }
        [queue addObjectsFromArray:v.subviews];
    }
}
static void XEUnwatch(XERailState *s) {
    for (UIScrollView *scroll in s.pinnedScrolls.allObjects) XERestorePinnedScroll(scroll);
    [s.pinnedScrolls removeAllObjects];
    for (UIView *v in s.watchedViews) {
        XEWeakRail *box=objc_getAssociatedObject(v,&XEWatchedKey);
        if (box.state==s) {
            objc_setAssociatedObject(v,&XEWatchedKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            NSArray *record=objc_getAssociatedObject(v,&XERailScrollStateKey);
            if (record && [v isKindOfClass:UIScrollView.class]) {
                UIScrollView *scroll=(UIScrollView *)v;
                objc_setAssociatedObject(v,&XERailScrollStateKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                scroll.scrollEnabled=[record[0] boolValue]; scroll.bounces=[record[1] boolValue];
                [scroll setContentOffset:[record[2] CGPointValue] animated:NO];
            }
        }
    }
    s.watchedViews=nil;
}
static void (*XEOrigSplitLayout)(UIViewController *, SEL);
static void (*XEOrigTabLayout)(UIViewController *, SEL);
static BOOL XEFrameNear(CGRect a, CGRect b) {
    return fabs(a.origin.x-b.origin.x)<0.5 && fabs(a.origin.y-b.origin.y)<0.5 &&
           fabs(a.size.width-b.size.width)<0.5 && fabs(a.size.height-b.size.height)<0.5;
}
static void XEFrame(UIView *v, CGRect f) {
    if (!v || XEFrameNear(v.frame,f)) return;
    // 非アニメーションなのは自前のジオメトリ補正だけ。ネイティブなナビゲーション、
    // スクロールや詳細遷移は本来のアニメーション動作を保つ。
    [UIView performWithoutAnimation:^{
        v.frame=f;
    }];
}
static void XERestoreFrame(UIView *v, CGRect applied, CGRect original) {
    if (v && XEFrameNear(v.frame,applied)) XEFrame(v,original);
}
static BOOL XENativeTabCandidate(UIView *v) {
    Class tabClass=NSClassFromString(@"T1TabView");
    return (tabClass && [v isKindOfClass:tabClass]) ||
        ([v respondsToSelector:NSSelectorFromString(@"panelID")] &&
         ([v respondsToSelector:@selector(imageName)] || [v respondsToSelector:@selector(scribePage)]));
}
static char XENavMaskKey;
static BOOL XEVisibleInside(UIView *v, UIView *bar) {
    if (!v || !bar || v==bar || ![v isDescendantOfView:bar]) return NO;
    for (UIView *p=v;p && p!=bar;p=p.superview)
        if (p.hidden || (p.alpha<0.01 && !objc_getAssociatedObject(p,&XENavMaskKey))) return NO;
    return v.bounds.size.width>1 && v.bounds.size.height>1;
}
static void XECollectNativeTabs(UIView *root, UIView *bar, NSMutableArray<UIView *> *out, NSUInteger depth) {
    if (!root || depth>16 || out.count>=24) return;
    if (XENativeTabCandidate(root) && XEVisibleInside(root,bar)) {
        if (![out containsObject:root]) [out addObject:root];
        return;
    }
    for (UIView *child in root.subviews)
        XECollectNativeTabs(child,bar,out,depth+1);
}
static UIView *XENativeTabInBranch(UIView *branch) {
    if (XENativeTabCandidate(branch)) return branch;
    for (UIView *child in branch.subviews) {
        UIView *found=XENativeTabInBranch(child);
        if (found) return found;
    }
    return nil;
}
static NSString *XENavKindForBranch(UIView *branch) {
    UIView *native=XENativeTabInBranch(branch);
    NSString *kind=XENavKind(native ?: branch);
    if (!native || native==branch) return kind;
    NSString *wrapperKind=XENavKind(branch);
    if (kind && wrapperKind && ![kind isEqual:wrapperKind]) return nil;
    return kind ?: wrapperKind;
}
static UIView *XETabCommonParent(NSArray<UIView *> *tabs, UIView *bar) {
    for (UIView *p=tabs.firstObject.superview;p;p=p.superview) {
        BOOL all=YES;
        for (UIView *v in tabs)
            if (v==p || ![v isDescendantOfView:p]) { all=NO; break; }
        if (all) return p;
        if (p==bar) break;
    }
    return nil;
}
static void XEHostStructure(UIView *v, NSMutableArray<NSString *> *out, NSUInteger depth) {
    if (!v || depth>5 || out.count>=24) return;
    [out addObject:[NSString stringWithFormat:@"%lu:%@ %.0fx%.0f%@",
        (unsigned long)depth,NSStringFromClass(v.class),v.bounds.size.width,v.bounds.size.height,
        v.hidden?@" hidden":@""]];
    for (UIView *child in v.subviews) XEHostStructure(child,out,depth+1);
}
static NSArray<UIView *> *XETabs(UIViewController *controller) {
    UIView *bar=controller.viewIfLoaded;
    if (!bar) return nil;
    id items=[controller respondsToSelector:@selector(tabViews)] ? [(id<XENativeTabBar>)controller tabViews] : nil;
    NSArray *raw=[items isKindOfClass:NSArray.class]?items:@[];
    NSMutableArray<UIView *> *native=[NSMutableArray array];
    NSMutableArray<NSString *> *facts=[NSMutableArray array];
    for (id item in raw) {
        UIView *v=[item isKindOfClass:UIView.class]?item:nil;
        if (!v && [item isKindOfClass:UIViewController.class]) v=[item viewIfLoaded];
        if (!v && [item respondsToSelector:@selector(tabView)]) {
            id candidate=[(id<XENativeTabEntry>)item tabView];
            if ([candidate isKindOfClass:UIView.class]) v=candidate;
        }
        [facts addObject:[NSString stringWithFormat:@"%@/%@/%@",NSStringFromClass([item class]),
            v.superview?NSStringFromClass(v.superview.class):@"detached",
            XEVisibleInside(v,bar)?@"visible":@"skip"]];
        if (v && XEVisibleInside(v,bar)) XECollectNativeTabs(v,bar,native,0);
    }
    // ホストのバージョンによっては、tabViews にキャッシュされた切り離し済みタブオブジェクトが現れる。
    XECollectNativeTabs(bar,bar,native,0);
    XETabDiscovery=[NSString stringWithFormat:@"raw=%lu native=%lu [%@]",
        (unsigned long)raw.count,(unsigned long)native.count,[facts componentsJoinedByString:@"; "]];
    if (native.count<2 || native.count>12) {
        NSMutableArray<NSString *> *tree=[NSMutableArray array];
        XEHostStructure(bar,tree,0);
        XETabDiscovery=[XETabDiscovery stringByAppendingFormat:@"\nHost: %@",[tree componentsJoinedByString:@"; "]];
        return nil;
    }
    UIView *parent=XETabCommonParent(native,bar);
    if (!parent) return nil;
    NSMutableArray<UIView *> *branches=[NSMutableArray array];
    for (UIView *tab in native) {
        UIView *branch=tab;
        while (branch.superview && branch.superview!=parent) branch=branch.superview;
        if (branch.superview!=parent || [branches containsObject:branch]) {
            XETabDiscovery=[XETabDiscovery stringByAppendingString:@" / shared wrapper"];
            return nil;
        }
        [branches addObject:branch];
    }
    return branches;
}
static UIViewController *XEFindTabChild(UIViewController *owner, Class cls, NSUInteger depth) {
    if (!owner || !cls || depth > 10) return nil;
    for (UIViewController *child in owner.childViewControllers) {
        if ([child isKindOfClass:cls] && child.viewIfLoaded) return child;
        UIViewController *found = XEFindTabChild(child, cls, depth+1);
        if (found) return found;
    }
    return nil;
}
static UIViewController *XEFindTabController(UIViewController *owner) {
    Class cls=NSClassFromString(@"T1TabBarViewController");
    if (!cls) return nil;
    if ([owner respondsToSelector:@selector(tabBarViewController)]) {
        id vc=[(id<XENativeSplit>)owner tabBarViewController];
        if ([vc isKindOfClass:cls]) return vc;
    }
    return XEFindTabChild(owner,cls,0);
}
static UIViewController *XEFindContent(UIViewController *owner) {
    if ([owner respondsToSelector:@selector(contentViewController)]) {
        id vc=[(id<XENativeSplit>)owner contentViewController];
        if ([vc isKindOfClass:UIViewController.class]) return vc;
    }
    return XEFindTabChild(owner,NSClassFromString(@"T1TabbedAppNavigationViewController"),0);
}
static UIView *XECommonAncestor(UIView *a, UIView *b, UIView *limit) {
    if (!a || !b || !limit) return nil;
    if (!(a==limit || [a isDescendantOfView:limit]) ||
        !(b==limit || [b isDescendantOfView:limit])) return nil;
    for (UIView *p=a.superview; p; p=p.superview) {
        if (b!=p && [b isDescendantOfView:p]) return p;
        if (p==limit) break;
    }
    return nil;
}
static UIView *XEBranch(UIView *view, UIView *ancestor) {
    if (!view || !ancestor || view==ancestor) return nil;
    for (UIView *p=view; p; p=p.superview) {
        if (p.superview==ancestor) return p;
        if (p==ancestor) break;
    }
    return nil;
}
static void XERestoreCompose(XERailState *s) {
    UIView *source=s.fixedComposeSource;
    if (source) {
        if (source.alpha<0.01) source.alpha=s.fixedComposeAlpha;
        source.accessibilityElementsHidden=s.fixedComposeAccessibility;
    }
    [s.fixedCompose removeFromSuperview]; s.fixedCompose=nil;
    s.fixedComposeSource=nil; s.fixedComposeControl=nil; s.fixedComposeOwner=nil; s.fixedComposeEvent=0;
    if (s.composeAdjusted) XERestoreFrame(s.compose,s.appliedCompose,s.originalCompose);
    s.composeAdjusted=NO; s.compose=nil;
}
static void XENavRestoreMask(XERailState *s, UIView *v) {
    NSArray<NSNumber *> *prior=[s.navHiddenAlpha objectForKey:v];
    if (prior) {
        if (v.alpha<0.01) v.alpha=prior[0].doubleValue;
        if (v.accessibilityElementsHidden) v.accessibilityElementsHidden=prior[1].boolValue;
        [s.navHiddenAlpha removeObjectForKey:v];
    }
    objc_setAssociatedObject(v,&XENavMaskKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}
static void XENavMask(XERailState *s, UIView *v) {
    if (!s.navHiddenAlpha) s.navHiddenAlpha=[NSMapTable weakToStrongObjectsMapTable];
    if (![s.navHiddenAlpha objectForKey:v])
        [s.navHiddenAlpha setObject:@[@(v.alpha),@(v.accessibilityElementsHidden)] forKey:v];
    objc_setAssociatedObject(v,&XENavMaskKey,@YES,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    if (v.alpha!=0) v.alpha=0;
    v.accessibilityElementsHidden=YES;
}
static void XERestoreTabs(XERailState *s) {
    XERestoreRailGlyphs(s);
    XEUnwatch(s);
    for (UIView *v in s.navHiddenAlpha.keyEnumerator.allObjects) XENavRestoreMask(s,v);
    for (NSUInteger i=0;i<s.innerViews.count;i++)
        XERestoreFrame(s.innerViews[i],s.innerApplied[i].CGRectValue,s.innerOriginals[i].CGRectValue);
    s.innerViews=nil; s.innerApplied=nil; s.innerOriginals=nil;
    for (UILabel *label in s.labelHidden) label.hidden=[[s.labelHidden objectForKey:label] boolValue];
    [s.labelHidden removeAllObjects];
    if (s.tabs.count==s.originalTabFrames.count && s.tabs.count==s.appliedTabFrames.count)
        for (NSUInteger i=0;i<s.tabs.count;i++)
            XERestoreFrame(s.tabs[i],s.appliedTabFrames[i].CGRectValue,s.originalTabFrames[i].CGRectValue);
    if (s.parentAdjusted) XERestoreFrame(s.tabParent,s.appliedParent,s.originalParent);
    for (NSInteger i=(NSInteger)s.wrappers.count-1;i>=0;i--)
        XERestoreFrame(s.wrappers[i],s.wrapperApplied[i].CGRectValue,s.wrapperOriginals[i].CGRectValue);
    s.wrappers=nil; s.wrapperOriginals=nil; s.wrapperApplied=nil;
    s.parentAdjusted=NO;
    s.tabs=nil; s.originalTabFrames=nil; s.appliedTabFrames=nil;
    [s.settingsTap.view removeGestureRecognizer:s.settingsTap]; s.settingsTap=nil;
    [s.fixedRail removeFromSuperview]; s.fixedRail=nil; s.fixedTabs=nil; s.fixedIndices=nil;
    [s.settings removeFromSuperview]; s.settings=nil;
    [s.profileButton removeFromSuperview]; s.profileButton=nil; s.accountAvatar=nil;
}
static void XEMaskRailForDash(XERailState *s, BOOL mask) {
    if (!s || !s.applied || s.nativeTabsOnly) return;
    if (mask && !s.dashRailMasked) {
        s.dashBarWasHidden=s.bar.hidden;
        s.dashRailMasked=YES;
    }
    if (mask) {
        XERestoreCompose(s);
        s.bar.hidden=YES;
        s.fixedRail.hidden=YES;
        s.settings.hidden=YES;
        s.profileButton.hidden=YES;
    } else if (s.dashRailMasked) {
        s.bar.hidden=s.dashBarWasHidden;
        s.fixedRail.hidden=NO;
        s.dashRailMasked=NO;
        s.settings.hidden=NO;
        s.profileButton.hidden=NO;
    }
}
static void XERestoreRail(XERailState *s) {
    if (!s) return;
    if (!s.applied) {
        if (!s.dashSuspended && s.rightPanel) XERestoreRight(s);
        return;
    }
    XEDashRestoreOverlay(s);
    XEMaskRailForDash(s,NO);
    s.applied=NO;
    XERestoreCompose(s);
    if (s.dashSuspended && s.rightPanel) {
        XERestoreRightCompose(s);
        if (!s.rightPanel.hidden) {
            UIViewController *active=s.rightAlternate ?: s.rightGuide;
            if (!s.rightCollapseApplied) [active beginAppearanceTransition:NO animated:NO];
            s.rightPanel.hidden=YES;
            if (!s.rightCollapseApplied) [active endAppearanceTransition];
        }
        XERestorePrimaryClip(s);
        XERestoreRightCenter(s);
        [s.rightHost.viewIfLoaded setNeedsLayout];
    } else XERestoreRight(s);
    XERestoreAvatar(s);
    XERestoreTabs(s);
    XERestoreFrame(s.content,s.appliedContent,s.originalContent);
    XERestoreFrame(s.bar,s.appliedBar,s.originalBar);
    if (objc_getAssociatedObject(s.tabController,&XETabRailKey)==s)
        objc_setAssociatedObject(s.tabController,&XETabRailKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    XEWeakRail *centerBox=objc_getAssociatedObject(s.content,&XEPrimaryColumnKey);
    if (centerBox.state==s) objc_setAssociatedObject(s.content,&XEPrimaryColumnKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    [s.tabController.viewIfLoaded setNeedsLayout];
    [s.content setNeedsLayout];
}
static NSString *XEReflowReason=@"not run";
static void XEReportGeometry(XERailState *s) {
    if (!s.bar || !s.tabs.count) return;
    NSMutableArray<NSString *> *positions=[NSMutableArray array];
    NSMutableArray<NSValue *> *rects=[NSMutableArray array];
    NSUInteger overlaps=0;
    for (UIView *branch in s.tabs) {
        UIView *tab=XENativeTabInBranch(branch);
        if (!tab || [s.navHiddenAlpha objectForKey:branch]) continue;
        CGRect r=[tab convertRect:tab.bounds toView:s.bar];
        for (NSValue *value in rects) {
            CGRect intersection=CGRectIntersection(r,value.CGRectValue);
            if (!CGRectIsNull(intersection) && intersection.size.width>2 && intersection.size.height>2) overlaps++;
        }
        [rects addObject:[NSValue valueWithCGRect:r]];
        id glyph=[tab respondsToSelector:@selector(imageView)] ? [(id<XENativeTabMetadata>)tab imageView] : nil;
        NSString *iconPosition=@"n/a";
        if ([glyph isKindOfClass:UIView.class] && [glyph isDescendantOfView:tab]) {
            UIView *icon=(UIView *)glyph;
            CGRect ir=[icon convertRect:icon.bounds toView:s.bar];
            iconPosition=[NSString stringWithFormat:@"%.0f,%.0f",CGRectGetMidX(ir),CGRectGetMidY(ir)];
        }
        [positions addObject:[NSString stringWithFormat:@"%@:(%.0f,%.0f %.0fx%.0f) icon=%@",
            XETabTitle(tab),r.origin.x,r.origin.y,r.size.width,r.size.height,iconPosition]];
    }
    XEGeometryReport=[NSString stringWithFormat:@"overlaps=%lu; %@",(unsigned long)overlaps,[positions componentsJoinedByString:@"; "]];
}
// 検証済みレールは、本来の階層と座標
// 系が無事な間だけ保持する。古いジオメトリをコンパクトなシーンや新しいシーンに適用しない。
static BOOL XECanRetainRail(XERailState *s) {
    if (!s.applied || !s.common.window || !s.bar || !s.content ||
        s.bar.superview!=s.common || s.content.superview!=s.common ||
        ![XEPrefs() boolForKey:XELayoutKey] ||
        !CGAffineTransformIsIdentity(s.bar.transform) ||
        !CGAffineTransformIsIdentity(s.content.transform)) return NO;
    return XEFrameNear(s.common.bounds,CGRectMake(s.appliedBar.origin.x,s.appliedBar.origin.y,
        s.appliedBar.size.width+s.appliedContent.size.width,s.appliedBar.size.height));
}
static BOOL XEAttachedRailTabs(XERailState *s) {
    if (!s.tabParent || !s.tabs.count || s.tabs.count!=s.appliedTabFrames.count ||
        s.innerViews.count!=s.innerApplied.count || s.wrappers.count!=s.wrapperApplied.count) return NO;
    if (s.tabParent!=s.bar && ![s.tabParent isDescendantOfView:s.bar]) return NO;
    for (UIView *v in s.tabs) if (v.superview!=s.tabParent) return NO;
    for (UIView *v in s.innerViews) if (![v isDescendantOfView:s.bar]) return NO;
    for (UIView *v in s.wrappers) if (![v isDescendantOfView:s.bar]) return NO;
    return YES;
}
// Resolve the rail color from the same preference as the theme pass. The
// native bar can be reset to black by X at any time, so it is not the source
// of truth when an explicit background override is active.
static UIColor *XEFixedRailBackground(XERailState *s) {
    if ([XEPrefs() boolForKey:XECustomThemeKey]) {
        UIColor *custom=XEColorFromRGB([XEPrefs() integerForKey:XEColorKeys()[0]]);
        if (custom) return custom;
    }
    if ([XEPrefs() integerForKey:XEThemeKey]==3) return XEColorFromRGB(0x15202b);
    UIColor *bg=s.bar.backgroundColor;
    UITraitCollection *traits=s.common.traitCollection;
    if (!bg || CGColorGetAlpha([bg resolvedColorWithTraitCollection:traits].CGColor)<0.98)
        bg=s.common.backgroundColor;
    if (!bg || CGColorGetAlpha([bg resolvedColorWithTraitCollection:traits].CGColor)<0.98)
        bg=UIColor.systemBackgroundColor;
    return [bg resolvedColorWithTraitCollection:traits];
}
// The fixed rail is a sibling of the timeline, just like the existing profile control.
// Only use it if every visible native tab has an unambiguous native index and glyph.
static void XEFixedRailUpdate(XERailState *s) {
    if (!s.applied || !s.common.window || s.dashSuspended || (XEDashActive(s.owner) && !s.dashOverlayActive)) { s.fixedRail.hidden=YES; return; }
    id receiver=s.tabController;
    SEL select=NSSelectorFromString(@"selectTabAtIndex:");
    Method method=receiver?class_getInstanceMethod(object_getClass(receiver),select):NULL;
    char ret[8]={0},arg[8]={0};
    if (method && method_getNumberOfArguments(method)==3) { method_getReturnType(method,ret,sizeof(ret)); method_getArgumentType(method,2,arg,sizeof(arg)); }
    id raw=[receiver respondsToSelector:@selector(tabViews)]?[(id<XENativeTabBar>)receiver tabViews]:nil;
    NSMutableArray *indices=[NSMutableArray array], *glyphs=[NSMutableArray array], *branches=[NSMutableArray array];
    if (ret[0]=='v' && (arg[0]=='Q'||arg[0]=='q') && [raw isKindOfClass:NSArray.class]) {
        for (UIView *branch in s.tabs) {
            if ([s.navHiddenAlpha objectForKey:branch]) continue;
            UIView *native=XENativeTabInBranch(branch) ?: branch;
            NSUInteger index=NSNotFound;
            for (NSUInteger i=0;i<[raw count];i++) {
                id item=raw[i]; UIView *v=[item isKindOfClass:UIView.class]?item:nil;
                if (!v && [item isKindOfClass:UIViewController.class]) v=[item viewIfLoaded];
                if (!v && [item respondsToSelector:@selector(tabView)]) { id candidate=[(id<XENativeTabEntry>)item tabView]; if ([candidate isKindOfClass:UIView.class]) v=candidate; }
                if (v && (v==native || v==branch || [native isDescendantOfView:v])) { if (index!=NSNotFound) { index=NSNotFound; break; } index=i; }
            }
            id glyph=[native respondsToSelector:@selector(imageView)]?[(id<XENativeTabMetadata>)native imageView]:nil;
            if (index==NSNotFound || [indices containsObject:@(index)] || ![glyph isKindOfClass:UIImageView.class] || ![(UIImageView *)glyph image]) { [indices removeAllObjects]; break; }
            [indices addObject:@(index)]; [glyphs addObject:glyph]; [branches addObject:branch];
        }
    }
    if (indices.count<2) { [s.fixedRail removeFromSuperview]; s.fixedRail=nil; s.fixedTabs=nil; s.fixedIndices=nil; return; }
    if (!s.fixedRail || ![s.fixedIndices isEqualToArray:indices]) {
        [s.fixedRail removeFromSuperview];
        s.fixedRail=[[UIView alloc] initWithFrame:s.appliedBar];
        objc_setAssociatedObject(s.fixedRail,&XEFixedRailColorOwnerKey,@YES,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        NSMutableArray *buttons=[NSMutableArray array];
        for (NSNumber *index in indices) {
            UIButton *b=[UIButton buttonWithType:UIButtonTypeCustom]; b.tag=index.integerValue;
            b.imageView.contentMode=UIViewContentModeScaleAspectFit;
            [b addTarget:s action:@selector(selectFixedTab:) forControlEvents:UIControlEventTouchUpInside];
            [s.fixedRail addSubview:b]; [buttons addObject:b];
        }
        s.fixedTabs=buttons; s.fixedIndices=indices.copy;
    }
    UIColor *bg=XEFixedRailBackground(s);
    if (![s.fixedRail.backgroundColor isEqual:bg]) {
        [UIView performWithoutAnimation:^{ s.fixedRail.backgroundColor=bg; }];
    }
    s.fixedRail.hidden=NO;
    if (s.fixedRail.superview!=s.common) [s.common addSubview:s.fixedRail];
    XEFrame(s.fixedRail,s.appliedBar);
    s.fixedAccountButton=nil;
    for (NSUInteger i=0;i<indices.count;i++) {
        UIButton *b=s.fixedTabs[i]; UIView *branch=branches[i]; UIImageView *glyph=glyphs[i];
        NSUInteger slot=[s.tabs indexOfObjectIdenticalTo:branch];
        if (slot>=s.appliedTabFrames.count) continue;
        CGRect f=s.appliedTabFrames[slot].CGRectValue;
        XEFrame(b,f); b.tintColor=glyph.tintColor ?: UIColor.labelColor;
        UIImage *image=glyph.image;
        if ([b imageForState:UIControlStateNormal]!=image) [b setImage:image forState:UIControlStateNormal];
        b.accessibilityLabel=(XENativeTabInBranch(branch) ?: branch).accessibilityLabel ?: XETabTitle(branch);
        b.accessibilityTraits=(XENativeTabInBranch(branch) ?: branch).accessibilityTraits | UIAccessibilityTraitButton;
        if (branch==s.accountAvatar) {
            s.fixedAccountButton=b;
            b.accessibilityLabel=@"アカウント切り替え";
            b.accessibilityTraits=UIAccessibilityTraitButton;
        }
    }
    [s.common bringSubviewToFront:s.fixedRail];
}
static void XEEnforceRailFrames(XERailState *s) {
    if (s.nativeTabsOnly) {
        if (s.applied && !s.busy && s.rightGuide) XELayoutRight(s);
        return;
    }
    if (s.busy || !XECanRetainRail(s)) return;
    BOOL dash=XEDashActive(s.owner);
    s.busy=YES;
    XEMaskRailForDash(s,dash && !s.dashOverlayActive);
    // 検証済みオーバーレイでは既存のデスクトップジオメトリを保つ。それ以外では
    // 0.5.8 と同様にネイティブドロワーに任せる。
    if (dash && !s.dashOverlayActive) { s.busy=NO; return; }
    XEPinRailTree(s);
    XEFrame(s.bar,s.appliedBar);
    XEApplyCenterFrame(s);
    for (NSUInteger i=0;i<s.wrappers.count;i++) XEFrame(s.wrappers[i],s.wrapperApplied[i].CGRectValue);
    for (NSUInteger i=0;i<s.tabs.count;i++) {
        UIView *v=s.tabs[i];
        if (v.superview!=s.tabParent) continue;
        XEFrame(v,s.appliedTabFrames[i].CGRectValue);
        if ([s.navHiddenAlpha objectForKey:v]) XENavMask(s,v);
    }
    for (NSUInteger i=0;i<s.innerViews.count;i++) {
        UIView *v=s.innerViews[i];
        if (v.superview && [v isDescendantOfView:s.bar]) XEFrame(v,s.innerApplied[i].CGRectValue);
    }
    s.settings.hidden=NO;
    s.profileButton.hidden=NO;
    XEFixedRailUpdate(s);
    XEBringSettings(s);
    // 既に取り付け済みの Guide と中央を同じレイアウトパスに保つ。
    // 低レベルのビューレイアウトコールバックから新しい Guide を作らない。
    if (s.rightReady && s.rightPanel && !s.rightLayoutBusy) XELayoutRight(s);
    if (!dash) { XEUpdateAvatar(s); XEAnchorNativeCompose(s); }
    else XERestoreCompose(s);
    XEReportGeometry(s);
    if (!dash) XEDashCaptureClosed(s);
    s.busy=NO;
}
static void XERailTrackingTick(void) {
    for (XERailState *s in XEPinnedRails.allObjects) {
        if (!s.applied || s.nativeTabsOnly || s.busy || s.dashSuspended || XEDashActive(s.owner) ||
            !XECanRetainRail(s) || !XEAttachedRailTabs(s)) continue;
        s.busy=YES;
        XEPinRailTree(s);
        XEFrame(s.bar,s.appliedBar);
        for (NSUInteger i=0;i<s.wrappers.count;i++) XEFrame(s.wrappers[i],s.wrapperApplied[i].CGRectValue);
        for (NSUInteger i=0;i<s.tabs.count;i++) XEFrame(s.tabs[i],s.appliedTabFrames[i].CGRectValue);
        for (NSUInteger i=0;i<s.innerViews.count;i++) XEFrame(s.innerViews[i],s.innerApplied[i].CGRectValue);
        // Keep native rail above a horizontally moving timeline without intercepting its gestures.
        NSArray *children=s.common.subviews;
        NSUInteger railIndex=[children indexOfObjectIdenticalTo:s.bar], contentIndex=[children indexOfObjectIdenticalTo:s.content];
        if (railIndex!=NSNotFound && contentIndex!=NSNotFound && railIndex<contentIndex) [s.common insertSubview:s.bar aboveSubview:s.content];
        XEFixedRailUpdate(s); XEBringSettings(s); XEAnchorNativeCompose(s);
        s.busy=NO;
    }
}
static BOOL XEReflowTabs(XERailState *s) {
    if (!s.applied || !s.bar || !s.owner) { XEReflowReason=@"missing state"; return NO; }
    NSArray<UIView *> *tabs=XETabs(s.tabController);
    if (!tabs.count) { XEReflowReason=@"no attached tab branches"; return NO; }
    UIView *parent=tabs.firstObject.superview;
    if (parent!=s.bar && ![parent isDescendantOfView:s.bar]) {
        XEReflowReason=@"tab parent outside rail"; return NO;
    }
    if (s.tabs && (![s.tabs isEqualToArray:tabs] || s.tabParent!=parent)) XERestoreTabs(s);
    s.tabParent=parent;
    XEPinRailTree(s);
    CGFloat w=CGRectGetWidth(s.appliedBar), h=CGRectGetHeight(s.appliedBar);
    CGFloat top=MAX(12.0,s.bar.safeAreaInsets.top+8.0);
    CGFloat bottom=MAX(12.0,s.bar.safeAreaInsets.bottom+8.0);
    CGFloat row=MIN(60.0,floor((h-top-bottom)/(tabs.count+2.0)));
    UIView *profile=nil;
    for (UIView *tab in tabs) {
        if (XEProfileTab(XENativeTabInBranch(tab) ?: tab)) {
            if (profile) { profile=nil; break; }
            profile=tab;
        }
    }
    if (row<40 || w<60) {
        XEReflowReason=[NSString stringWithFormat:@"rail %.0fx%.0f row %.0f",w,h,row];
        return NO;
    }
    // 複製ビューではなく、実際のネイティブバーのラッパーチェーンをリサイズする。
    NSMutableArray<UIView *> *chain=[NSMutableArray array];
    for (UIView *v=parent; v && v!=s.bar; v=v.superview)
        [chain insertObject:v atIndex:0];
    if (chain.count>16) { XEReflowReason=@"wrapper chain too deep"; return NO; }
    if (s.wrappers && ![s.wrappers isEqualToArray:chain]) XERestoreTabs(s);
    NSMutableArray<NSValue *> *wo=[NSMutableArray array], *wa=[NSMutableArray array];
    for (NSUInteger i=0;i<chain.count;i++) {
        UIView *v=chain[i];
        CGRect prior=v.frame;
        if ([s.wrappers isEqualToArray:chain] && i<s.wrapperApplied.count &&
            XEFrameNear(prior,s.wrapperApplied[i].CGRectValue)) prior=s.wrapperOriginals[i].CGRectValue;
        CGRect dest=v.superview.bounds;
        [wo addObject:[NSValue valueWithCGRect:prior]];
        [wa addObject:[NSValue valueWithCGRect:dest]];
        XEFrame(v,dest);
    }
    s.wrappers=chain; s.wrapperOriginals=wo; s.wrapperApplied=wa;
    NSMutableArray<NSValue *> *original=[NSMutableArray array], *applied=[NSMutableArray array];
    if (!s.labelHidden) s.labelHidden=[NSMapTable weakToStrongObjectsMapTable];
    // フレーム復元用に元のタブ一覧を保持し、認識できた表示スロットだけを並べ替える。
    NSMutableDictionary<NSString *,NSMutableArray<UIView *> *> *groups=[NSMutableDictionary dictionary];
    for (UIView *tab in tabs) {
        NSString *key=XENavKindForBranch(tab);
        if (tab==profile || !key) continue;
        if (!groups[key]) groups[key]=[NSMutableArray array]; [groups[key] addObject:tab];
    }
    NSArray *hidden=XENavHidden(); NSMutableArray<UIView *> *visible=[NSMutableArray array];
    NSMutableArray<UIView *> *sorted=[NSMutableArray array];
    for (NSString *key in XENavOrder()) if (groups[key].count==1 && ![hidden containsObject:key]) [sorted addObject:groups[key].firstObject];
    NSArray *storedOrder=[XEPrefs() arrayForKey:XENavOrderKey];
    BOOL customOrder=XENavArrayValid(storedOrder,YES) && storedOrder.count>0;
    NSUInteger sortedIndex=0;
    for (UIView *tab in tabs) {
        if (tab==profile) { XENavRestoreMask(s,tab); continue; }
        NSString *key=XENavKindForBranch(tab);
        BOOL known=key && groups[key].count==1;
        if (key && [hidden containsObject:key]) { XENavMask(s,tab); continue; }
        XENavRestoreMask(s,tab);
        [visible addObject:(customOrder && known && sortedIndex<sorted.count) ? sorted[sortedIndex++] : tab];
    }
    NSUInteger regularIndex=visible.count;
    NSMutableArray<UIView *> *inner=[NSMutableArray array];
    NSMutableArray<NSValue *> *innerOriginal=[NSMutableArray array], *innerApplied=[NSMutableArray array];
    for (NSUInteger i=0;i<tabs.count;i++) {
        UIView *tab=tabs[i];
        CGRect before=tab.frame;
        if ([s.tabs isEqualToArray:tabs] && i<s.appliedTabFrames.count &&
            XEFrameNear(before,s.appliedTabFrames[i].CGRectValue))
            before=s.originalTabFrames[i].CGRectValue;
        NSUInteger slot=[visible indexOfObjectIdenticalTo:tab];
        CGFloat y=tab==profile ? h-bottom-row : slot==NSNotFound ? top : top+slot*row;
        CGRect f=CGRectMake(0,y,w,row);
        NSMutableArray<UILabel *> *labels=[NSMutableArray array];
        XECollectTitleLabels(tab,XETabTitle(XENativeTabInBranch(tab) ?: tab),labels);
        for (UILabel *label in labels) {
            if (![s.labelHidden objectForKey:label]) [s.labelHidden setObject:@(label.hidden) forKey:label];
            label.hidden=YES;
        }
        [original addObject:[NSValue valueWithCGRect:before]];
        [applied addObject:[NSValue valueWithCGRect:f]];
        XEFrame(tab,f);
        // TFNCustomTabHostView は本物の T1TabView を横方向に
        // 配置されたホスト内に保持する。外側の分岐だけでなく、その内側経路を再配置する。
        UIView *native=XENativeTabInBranch(tab);
        NSMutableArray<UIView *> *path=[NSMutableArray array];
        for (UIView *v=native;v && v!=tab;v=v.superview) [path insertObject:v atIndex:0];
        for (UIView *v in path) {
            CGRect old=v.frame;
            NSUInteger priorIndex=[s.innerViews indexOfObjectIdenticalTo:v];
            if (s.innerViews && priorIndex!=NSNotFound && priorIndex<s.innerApplied.count &&
                XEFrameNear(old,s.innerApplied[priorIndex].CGRectValue)) old=s.innerOriginals[priorIndex].CGRectValue;
            CGRect desired=v.superview.bounds;
            [inner addObject:v]; [innerOriginal addObject:[NSValue valueWithCGRect:old]];
            [innerApplied addObject:[NSValue valueWithCGRect:desired]];
            XEFrame(v,desired);
        }
    }
    s.innerViews=inner; s.innerOriginals=innerOriginal; s.innerApplied=innerApplied;
    s.tabs=tabs; s.originalTabFrames=original; s.appliedTabFrames=applied;
    // 歯車はネイティブ設定アクションを開く。2本指長押しで XEnhanced 設定を開く。
    if (!s.settings) {
        UIButton *button=[UIButton buttonWithType:UIButtonTypeSystem];
        [button setImage:[UIImage systemImageNamed:@"gearshape"] forState:UIControlStateNormal];
        button.tintColor=UIColor.labelColor;
        button.accessibilityLabel=@"XEnhanced 設定";
        [button addTarget:s action:@selector(showSettings:) forControlEvents:UIControlEventTouchUpInside];
        s.settings=button;
        [s.common addSubview:button];
    }
    // インタラクティブなボタンを X のタブ専用ヒットテスト用ラッパーの外に保つ。
    if (s.settings.superview!=s.common) [s.common addSubview:s.settings];
    XEFrame(s.settings,CGRectMake(s.appliedBar.origin.x,s.appliedBar.origin.y+
        (profile ? top+regularIndex*row : h-bottom-row),w,row));
    s.accountAvatar=profile;
    if (profile) {
        if (!s.profileButton) {
            UIButton *button=[UIButton buttonWithType:UIButtonTypeSystem];
            UIImageSymbolConfiguration *configuration=[UIImageSymbolConfiguration configurationWithPointSize:24 weight:UIImageSymbolWeightRegular];
            [button setImage:[UIImage systemImageNamed:@"person" withConfiguration:configuration] forState:UIControlStateNormal];
            button.tintColor=UIColor.labelColor;
            button.accessibilityLabel=@"プロフィール";
            [button addTarget:s action:@selector(showProfile:) forControlEvents:UIControlEventTouchUpInside];
            s.profileButton=button;
        }
        if (s.profileButton.superview!=s.common) [s.common addSubview:s.profileButton];
        XEFrame(s.profileButton,CGRectMake(s.appliedBar.origin.x,s.appliedBar.origin.y+h-bottom-2*row,w,row));
        s.profileButton.enabled=XECommandReceiver(s,NSSelectorFromString(@"handleProfilePanelKeyCommand"))!=nil;
        s.profileButton.hidden=NO;
    } else {
        [s.profileButton removeFromSuperview]; s.profileButton=nil;
    }
    XEFixedRailUpdate(s);
    XEBringSettings(s);
    NSMutableOrderedSet<UIView *> *watch=[NSMutableOrderedSet orderedSetWithObject:s.bar];
    [watch addObjectsFromArray:chain]; [watch addObjectsFromArray:tabs]; [watch addObjectsFromArray:inner];
    NSArray *watched=watch.array;
    if (![s.watchedViews isEqualToArray:watched]) {
        XEUnwatch(s); s.watchedViews=watched;
        for (UIView *v in watched) XEWatchLayout(v,s);
    }
    XEPinRailTree(s);
    XEReportGeometry(s);
    XEReflowReason=[NSString stringWithFormat:@"ok / %lu branches / %lu wrappers / %lu inner / row %.0f",
        (unsigned long)tabs.count,(unsigned long)chain.count,(unsigned long)inner.count,row];
    return YES;
}
@interface XESettingsGestureTarget : NSObject
@property(nonatomic,weak) UIViewController *owner;
@end
@implementation XESettingsGestureTarget
- (void)open:(UILongPressGestureRecognizer *)g {
    if (g.state==UIGestureRecognizerStateBegan) XEShowSettings(self.owner);
}
@end
static void XEAddSettingsGesture(UIViewController *owner) {
    if (!owner.viewIfLoaded || objc_getAssociatedObject(owner,&XEGestureKey)) return;
    XESettingsGestureTarget *target=[XESettingsGestureTarget new]; target.owner=owner;
    UILongPressGestureRecognizer *g=[[UILongPressGestureRecognizer alloc] initWithTarget:target action:@selector(open:)];
    g.numberOfTouchesRequired=2; g.minimumPressDuration=0.8; g.cancelsTouchesInView=NO;
    [owner.view addGestureRecognizer:g];
    objc_setAssociatedObject(owner,&XEGestureKey,target,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}
// URL や捏造したアクションではなく、X 実際のフローティング投稿コントロールを使う。
// 現在の親と表示中のヒットテスト範囲内でのみ移動する。
static UIView *XEFindCompose(UIViewController *vc, UIWindow *window, NSUInteger depth) {
    if (!vc || depth>12 || vc.viewIfLoaded.window!=window) return nil;
    if ([vc respondsToSelector:@selector(floatingActionButton)]) {
        id item=[(id<XENativeComposeOwner>)vc floatingActionButton];
        if ([item isKindOfClass:UIView.class]) {
            UIView *v=item;
            if (v.window==window && v.superview && !v.hidden && v.alpha>0.9 &&
                v.userInteractionEnabled && v.bounds.size.width>=32 && v.bounds.size.width<=100 &&
                v.bounds.size.height>=32 && v.bounds.size.height<=100) return v;
        }
    }
    for (UIViewController *child in vc.childViewControllers) {
        UIView *v=XEFindCompose(child,window,depth+1);
        if (v) return v;
    }
    return nil;
}
static UIView *XEFindFloatingView(UIView *view, UIWindow *window, NSUInteger depth) {
    if (!view || depth>18 || view.window!=window || view.hidden || view.alpha<0.01) return nil;
    Class cls=NSClassFromString(@"TFNFloatingActionButton");
    if (cls && [view isKindOfClass:cls] && view.userInteractionEnabled && view.superview &&
        view.bounds.size.width>=32 && view.bounds.size.width<=100 &&
        view.bounds.size.height>=32 && view.bounds.size.height<=100) return view;
    for (UIView *child in view.subviews) {
        UIView *found=XEFindFloatingView(child,window,depth+1);
        if (found) return found;
    }
    return nil;
}
// A single visible native-looking composer, independent of the scrolling hierarchy.
// The original native control remains the action receiver; no new compose action is invented.
static void XEAnchorNativeCompose(XERailState *s) {
    UIWindow *window=s.common.window;
    UIViewController *top=XEPrimaryNav(s).topViewController;
    if (!s.applied || !window || s.dashSuspended || XEDashActive(s.owner) ||
        [XEPrefs() boolForKey:XEHideComposeKey] || window.rootViewController.presentedViewController ||
        s.owner.presentedViewController || !top || top.viewIfLoaded.window!=window) {
        XERestoreCompose(s); return;
    }
    UIView *source=s.fixedComposeSource;
    if (source && (s.fixedComposeOwner!=top || source.window!=window || source.hidden ||
        ![source isDescendantOfView:s.content] || !s.fixedComposeControl.enabled ||
        s.fixedComposeControl.window!=window)) { XERestoreCompose(s); source=nil; }
    if (!source) {
        UIView *button=XEFindCompose(top,window,0);
        if (!button) button=XEFindFloatingView(top.viewIfLoaded,window,0);
        if (!button) button=XEFindCompose(s.owner,window,0);
        if (!button || ![button isDescendantOfView:s.content] || button.alpha<0.9) return;
        UIControlEvents event=0; UIControl *control=XEComposeControl(button,&event,0);
        if (!control || !control.enabled || !event || CGRectIsEmpty(button.bounds)) return;
        UIGraphicsImageRenderer *renderer=[[UIGraphicsImageRenderer alloc] initWithSize:button.bounds.size];
        UIImage *image=[renderer imageWithActions:^(UIGraphicsImageRendererContext *ctx){
            [button.layer renderInContext:ctx.CGContext];
        }];
        if (!image) return;
        UIButton *fixed=[UIButton buttonWithType:UIButtonTypeCustom];
        [fixed setImage:[image imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal] forState:UIControlStateNormal];
        fixed.imageView.contentMode=UIViewContentModeScaleAspectFit;
        fixed.accessibilityLabel=button.accessibilityLabel ?: control.accessibilityLabel ?: @"ポストする";
        [fixed addTarget:s action:@selector(activateFixedCompose:) forControlEvents:UIControlEventTouchUpInside];
        s.fixedCompose=fixed; s.fixedComposeSource=button; s.fixedComposeControl=control;
        s.fixedComposeOwner=top; s.fixedComposeEvent=event; s.fixedComposeAlpha=button.alpha;
        s.fixedComposeAccessibility=button.accessibilityElementsHidden;
        source=button;
    }
    CGRect area=s.rightCenterAdjusted?s.rightAppliedCenter:s.appliedContent;
    CGFloat w=source.bounds.size.width,h=source.bounds.size.height;
    if (w<32 || w>100 || h<32 || h>100 || CGRectIsEmpty(area)) { XERestoreCompose(s); return; }
    CGRect frame=CGRectMake(CGRectGetMaxX(area)-MAX(16.0,s.content.safeAreaInsets.right+12.0)-w,
                            CGRectGetMaxY(area)-MAX(16.0,s.content.safeAreaInsets.bottom+12.0)-h,w,h);
    if (!CGRectContainsRect(s.common.bounds,frame)) { XERestoreCompose(s); return; }
    [UIView performWithoutAnimation:^{
        if (s.fixedCompose.superview!=s.common) [s.common addSubview:s.fixedCompose];
        XEFrame(s.fixedCompose,frame);
        source.alpha=0; source.accessibilityElementsHidden=YES;
        if (s.common.subviews.lastObject!=s.fixedCompose) [s.common bringSubviewToFront:s.fixedCompose];
    }];
}
static UIView *XEFindTrendPane(UIViewController *vc, UIView *host, CGRect content, NSUInteger depth) {
    if (!vc || depth>12 || vc.viewIfLoaded.window!=host.window) return nil;
    NSString *name=NSStringFromClass(vc.class);
    if ([name isEqualToString:@"T1TrendsLandingViewController"] ||
        [name isEqualToString:@"TTSSearchContainerViewController"] ||
        [name isEqualToString:@"TTSSearchContainerViewControllerV2"]) {
        UIView *v=vc.viewIfLoaded;
        CGRect r=[v convertRect:v.bounds toView:host];
        // 既に独立した右ペインだけを対象とし、主要な検索タブは対象にしない。
        if (!v.hidden && v.alpha>0.9 && r.size.width>=240 && r.size.width<=440 &&
            CGRectGetMinX(r)>=CGRectGetMidX(content) &&
            CGRectGetMaxX(r)<=CGRectGetMaxX(content)+1 &&
            CGRectGetMaxY(r)<CGRectGetMaxY(content)-72) return v;
    }
    for (UIViewController *child in vc.childViewControllers) {
        UIView *v=XEFindTrendPane(child,host,content,depth+1);
        if (v) return v;
    }
    return nil;
}
static void XEReflowCompose(XERailState *s) {
    UIView *host=s.owner.viewIfLoaded;
    UIView *pane=XEFindTrendPane(s.owner,host,s.appliedContent,0);
    UIView *button=XEFindCompose(s.owner,host.window,0);
    if (!pane || !button || !button.superview) { XERestoreCompose(s); return; }
    if (s.compose!=button) XERestoreCompose(s);
    UIView *parent=button.superview;
    CGRect paneRect=[pane convertRect:pane.bounds toView:host];
    CGFloat x=CGRectGetMidX(paneRect);
    CGFloat top=CGRectGetMaxY(paneRect)+12;
    CGFloat bottom=CGRectGetMaxY(s.appliedContent)-MAX(12.0,host.safeAreaInsets.bottom);
    CGFloat y=(top+bottom)*0.5;
    if (bottom-top<button.frame.size.height) { XERestoreCompose(s); return; }
    CGPoint center=[parent convertPoint:CGPointMake(x,y) fromView:host];
    CGRect dest=CGRectMake(center.x-button.frame.size.width*0.5,
                           center.y-button.frame.size.height*0.5,
                           button.frame.size.width,button.frame.size.height);
    if (!CGRectContainsRect(parent.bounds,dest)) { XERestoreCompose(s); return; }
    if (!s.composeAdjusted || !XEFrameNear(button.frame,s.appliedCompose)) s.originalCompose=button.frame;
    s.compose=button; s.composeAdjusted=YES; s.appliedCompose=dest;
    XEFrame(button,dest);
}

// 引数なしでオブジェクトを返す実際の ObjC getter だけを呼ぶ。
static id XEGet(id object, NSString *name) {
    SEL sel=NSSelectorFromString(name);
    if (!object || !XEHasObjectReturn(object_getClass(object),sel,2)) return nil;
    return ((id (*)(id,SEL))[object methodForSelector:sel])(object,sel);
}
static BOOL XEBool(id object, NSString *name) {
    SEL sel=NSSelectorFromString(name);
    Method m=object ? class_getInstanceMethod(object_getClass(object),sel):NULL;
    if (!m || method_getNumberOfArguments(m)!=2) return NO;
    char type[8]={0}; method_getReturnType(m,type,sizeof(type));
    if (type[0]!='B' && type[0]!='c') return NO;
    return ((BOOL (*)(id,SEL))[object methodForSelector:sel])(object,sel);
}
// 閉じたデスクトップジオメトリだけをキャッシュする。本物の Dash view controller
// と既存のビュー階層を使い、アカウントデータをコピーしたりアクションを再作成したりしない。
static void XEDashCaptureClosed(XERailState *s) {
    UIView *root=s.owner.viewIfLoaded;
    if (!s.applied || s.dashOverlayActive || XEDashActive(s.owner) || !root.window ||
        !s.common || (s.common!=root && ![s.common isDescendantOfView:root])) return;
    NSMapTable<UIView *, NSValue *> *frames=[NSMapTable weakToStrongObjectsMapTable];
    for (UIView *v=s.common; v && v!=root; v=v.superview) {
        if (!CGAffineTransformIsIdentity(v.transform)) return;
        [frames setObject:[NSValue valueWithCGRect:v.frame] forKey:v];
    }
    s.dashClosedFrames=frames;
    s.dashClosedRoot=root;
    s.dashClosedBounds=root.bounds;
}
static UIView *XEDashMenuView(XERailState *s) {
    id controller=XEGet(s.owner,@"dashContentController");
    NSArray *candidates=@[XEGet(s.owner,@"currentDashViewController") ?: NSNull.null,
        XEGet(s.owner,@"dashViewController") ?: NSNull.null,
        XEGet(controller,@"currentDashViewController") ?: NSNull.null,
        XEGet(controller,@"dashViewController") ?: NSNull.null,
        controller ?: NSNull.null];
    UIView *root=s.owner.viewIfLoaded;
    for (id candidate in candidates) {
        if (![candidate isKindOfClass:UIViewController.class]) continue;
        UIView *view=[(UIViewController *)candidate viewIfLoaded];
        if (view && view!=root && [view isDescendantOfView:root] &&
            view.window==root.window && !view.hidden && view.alpha>0.01 &&
            ![s.common isDescendantOfView:view] && ![view isDescendantOfView:s.common]) return view;
    }
    return nil;
}
static void XEDashRestoreOverlay(XERailState *s) {
    if (!s.dashOverlayActive || s.dashOverlayBusy) return;
    s.dashOverlayBusy=YES;
    UIView *content=s.dashMovedContent, *menu=s.dashMovedMenu, *parent=s.dashOverlayParent;
    // 閉じたネイティブレイアウトは既に閉じた目標と等しい。それを
    // 開く補正と誤認してタイムラインを再び右へ動かさない。
    if (XEDashActive(s.owner) && content.superview==parent && parent)
        XERestoreFrame(content,s.dashAppliedContentFrame,s.dashNativeContentFrame);
    if (menu.superview==parent && parent) {
        XERestoreFrame(menu,s.dashAppliedMenuFrame,s.dashNativeMenuFrame);
        if (s.dashChangedOrder && parent.subviews.lastObject==menu &&
            s.dashNativeMenuIndex<parent.subviews.count)
            [parent insertSubview:menu atIndex:s.dashNativeMenuIndex];
    }
    s.bar.userInteractionEnabled=s.dashBarInteraction;
    s.dashOverlayActive=NO; s.dashChangedOrder=NO;
    s.dashMovedContent=nil; s.dashMovedMenu=nil; s.dashOverlayParent=nil;
    s.dashOverlayBusy=NO;
}
static BOOL XEDashOverlay(XERailState *s) {
    if (!s.applied || s.dashOverlayBusy || !XEDashActive(s.owner)) return NO;
    UIView *root=s.owner.viewIfLoaded;
    if (!root.window || s.dashClosedRoot!=root || !XEFrameNear(root.bounds,s.dashClosedBounds) ||
        !XECanRetainRail(s)) {
        XEDashRestoreOverlay(s); XEDashReport=@"native fallback: closed geometry unavailable"; return NO;
    }
    UIView *menuView=XEDashMenuView(s);
    UIView *parent=XECommonAncestor(s.common,menuView,root);
    UIView *content=XEBranch(s.common,parent), *menu=XEBranch(menuView,parent);
    NSValue *saved=content?[s.dashClosedFrames objectForKey:content]:nil;
    if (!saved || !parent || !menu || menu==content || content.superview!=parent || menu.superview!=parent ||
        !CGAffineTransformIsIdentity(content.transform) || !CGAffineTransformIsIdentity(menu.transform)) {
        XEDashRestoreOverlay(s); XEDashReport=[NSString stringWithFormat:@"native fallback: separate branches not verified / common %@ / menu %@ / parent %@",
            s.common?NSStringFromClass(s.common.class):@"none",menuView?NSStringFromClass(menuView.class):@"none",
            parent?NSStringFromClass(parent.class):@"none"]; return NO;
    }
    if (s.dashOverlayActive && (s.dashMovedContent!=content || s.dashMovedMenu!=menu || s.dashOverlayParent!=parent))
        XEDashRestoreOverlay(s);
    CGRect closed=saved.CGRectValue;
    CGRect nativeContent=content.frame, nativeMenu=menu.frame;
    if (s.dashOverlayActive) {
        if (XEFrameNear(nativeContent,s.dashAppliedContentFrame)) nativeContent=s.dashNativeContentFrame;
        if (XEFrameNear(nativeMenu,s.dashAppliedMenuFrame)) nativeMenu=s.dashNativeMenuFrame;
    }
    CGFloat width=CGRectGetWidth(nativeMenu), shift=CGRectGetMinX(nativeContent)-CGRectGetMinX(closed);
    CGFloat railWidth=CGRectGetWidth(s.appliedBar);
    // 想定外の全画面ラッパー、回転、スケーリング、モーダル
    // レイアウトを拒否する。不確かな場合は元のネイティブ動作を保持する。
    if (width<200 || width>480 || CGRectGetHeight(nativeMenu)<200 ||
        fabs(CGRectGetWidth(nativeContent)-CGRectGetWidth(closed))>2 ||
        fabs(CGRectGetHeight(nativeContent)-CGRectGetHeight(closed))>2 ||
        fabs(CGRectGetMinY(nativeContent)-CGRectGetMinY(closed))>2 ||
        shift < -2 || shift > width+100) {
        XEDashRestoreOverlay(s); XEDashReport=[NSString stringWithFormat:@"native fallback: unexpected geometry / closed %@ / content %@ / menu %@",
            NSStringFromCGRect(closed),NSStringFromCGRect(nativeContent),NSStringFromCGRect(nativeMenu)]; return NO;
    }
    // 新しいタイマーではなく、ネイティブな変位を進捗として使う。
    // 完全に開いた端点では、ドロワーはレールの直後から始まる。
    BOOL transitioning=XEBool(s.owner,@"isDashTransitioning");
    CGFloat progress=transitioning?MIN(1.0,MAX(0.0,shift/width)):1.0;
    if (progress<0.01) { XEDashRestoreOverlay(s); return NO; }
    CGRect targetMenu=nativeMenu;
    targetMenu.origin.x=CGRectGetMinX(closed)+railWidth-(1.0-progress)*width;
    s.dashOverlayBusy=YES;
    if (!s.dashOverlayActive) {
        s.dashBarInteraction=s.bar.userInteractionEnabled;
        s.dashNativeMenuIndex=[parent.subviews indexOfObjectIdenticalTo:menu];
        s.dashChangedOrder=NO;
    }
    s.dashMovedContent=content; s.dashMovedMenu=menu; s.dashOverlayParent=parent;
    s.dashNativeContentFrame=nativeContent; s.dashNativeMenuFrame=nativeMenu;
    s.dashAppliedContentFrame=closed; s.dashAppliedMenuFrame=targetMenu;
    s.dashOverlayActive=YES;
    [UIView performWithoutAnimation:^{
        XEFrame(content,closed);
        XEFrame(menu,targetMenu);
        if (parent.subviews.lastObject!=menu) {
            [parent bringSubviewToFront:menu]; s.dashChangedOrder=YES;
        }
        XEMaskRailForDash(s,NO);
        // ネイティブな Dash の閉じる／選択コントロールが操作の所有権を保持する。
        // レールのタップで別のナビゲーションを始めさせない。
        s.bar.userInteractionEnabled=NO;
    }];
    s.dashOverlayBusy=NO;
    XEDashReport=[NSString stringWithFormat:@"native overlay / %@ / menu %@ / content %@ / progress %.2f",
        NSStringFromClass(menuView.class),NSStringFromCGRect(targetMenu),NSStringFromCGRect(closed),progress];
    return YES;
}
// バッジ／アバターを含む分岐全体ではなく、実際のタブグリフを再着色する。
static void XERestoreGlyph(UIImageView *glyph) {
    NSArray *record=objc_getAssociatedObject(glyph,&XERailGlyphKey);
    if (!record) return;
    if (glyph.image==record[1]) glyph.image=record[0];
    if ([glyph.tintColor isEqual:record[3]]) glyph.tintColor=record[2];
    objc_setAssociatedObject(glyph,&XERailGlyphKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}
static void XERestoreRailGlyphs(XERailState *s) {
    for (UIImageView *glyph in s.railGlyphs.allObjects) XERestoreGlyph(glyph);
    [s.railGlyphs removeAllObjects];
}
static void XEColorRailGlyphs(XERailState *s) {
    if (!XEHasAccentOverride()) { XERestoreRailGlyphs(s); return; }
    if (!s.railGlyphs) s.railGlyphs=[NSHashTable weakObjectsHashTable];
    NSHashTable *current=[NSHashTable weakObjectsHashTable];
    UIColor *color=XEAccentColor();
    for (UIView *branch in s.tabs) {
        UIView *tab=XENativeTabInBranch(branch);
        if (!tab || branch==s.accountAvatar || XEProfileTab(tab) || ![tab respondsToSelector:@selector(imageView)]) continue;
        id candidate=[(id<XENativeTabMetadata>)tab imageView];
        if (![candidate isKindOfClass:UIImageView.class] || ![candidate isDescendantOfView:tab]) continue;
        UIImageView *glyph=candidate;
        UIImage *image=glyph.image;
        if (!image || image.size.width>100 || image.size.height>100) continue;
        [current addObject:glyph]; [s.railGlyphs addObject:glyph];
        NSArray *record=objc_getAssociatedObject(glyph,&XERailGlyphKey);
        UIImage *original=(record && image==record[1]) ? record[0] : image;
        UIImage *rendered=(record && image==record[1]) ? image : [original imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate];
        UIColor *prior=(record && [glyph.tintColor isEqual:record[3]]) ? record[2] : (glyph.tintColor ?: UIColor.labelColor);
        objc_setAssociatedObject(glyph,&XERailGlyphKey,@[original,rendered,prior,color],OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        if (glyph.image!=rendered) glyph.image=rendered;
        if (![glyph.tintColor isEqual:color]) glyph.tintColor=color;
    }
    for (UIImageView *glyph in s.railGlyphs.allObjects) if (![current containsObject:glyph]) { XERestoreGlyph(glyph); [s.railGlyphs removeObject:glyph]; }
}
static void XEBringSettings(XERailState *s) {
    s.settings.tintColor=XEAccentColor(); s.profileButton.tintColor=XEAccentColor();
    XEColorRailGlyphs(s);
    if (s.settings.superview==s.common && s.common && s.common.subviews.lastObject!=s.settings)
        [s.common bringSubviewToFront:s.settings];
    if (s.profileButton.superview==s.common && s.common && s.common.subviews.lastObject!=s.profileButton)
        [s.common bringSubviewToFront:s.profileButton];
    UIWindow *window=s.settings.window;
    if (window && s.settingsTap.view!=window) {
        [s.settingsTap.view removeGestureRecognizer:s.settingsTap];
        UITapGestureRecognizer *tap=[[UITapGestureRecognizer alloc] initWithTarget:s action:@selector(settingsTapAction:)];
        tap.delegate=s; tap.cancelsTouchesInView=YES;
        s.settingsTap=tap; [window addGestureRecognizer:tap];
    }
}
static UINavigationController *XEPrimaryNav(XERailState *s) {
    id delegate=XEGet(s.owner,@"delegate");
    id nav=XEGet(delegate,@"currentTabNavigationController") ?: XEGet(XEGet(delegate,@"appNavigation"),@"currentPanelNavigationController");
    return [nav isKindOfClass:UINavigationController.class] ? nav:nil;
}
static BOOL XEAvatarItem(UIBarButtonItem *item) {
    NSString *name=NSStringFromClass(item.class).lowercaseString;
    NSString *view=NSStringFromClass(item.customView.class).lowercaseString ?: @"";
    return [name isEqualToString:@"t1dashbarbuttonitem"] ||
           [name containsString:@"tabrootavatarbarbuttonitem"] ||
           [view containsString:@"tabrootavatar"] ||
           [name containsString:@"avatarbarbuttonitem"];
}
// 各ネイティブナビゲーション項目を個別に追跡する。選択中のタブやアカウント
// 変更で、表示中のナビゲーションバーを置き換えずに項目が置き換わることがある。
static char XEAvatarBarKey;
static BOOL XEAvatarBarEligible(UINavigationBar *bar, XERailState *s) {
    return s.applied && [XEPrefs() boolForKey:XELayoutKey] &&
        s.content && bar.window && bar.window==s.content.window &&
        [bar isDescendantOfView:s.content] &&
        ![bar isDescendantOfView:s.bar] &&
        !(s.rightPanel && [bar isDescendantOfView:s.rightPanel]) &&
        !XEDashActive(s.owner);
}
static NSUInteger XEFilterAvatarItem(UINavigationItem *item, XERailState *s) {
    if (!item) return 0;
    NSArray<UIBarButtonItem *> *items=item.leftBarButtonItems ?: @[];
    NSMutableArray<UIBarButtonItem *> *remaining=[NSMutableArray array];
    NSUInteger removed=0;
    for (UIBarButtonItem *button in items) {
        if (XEAvatarItem(button)) removed++;
        else [remaining addObject:button];
    }
    if (!removed) return 0;
    if (!s.avatarOriginals) s.avatarOriginals=[NSMapTable weakToStrongObjectsMapTable];
    if (!s.avatarApplied) s.avatarApplied=[NSMapTable weakToStrongObjectsMapTable];
    [s.avatarOriginals setObject:items forKey:item];
    [s.avatarApplied setObject:[remaining copy] forKey:item];
    item.leftBarButtonItems=remaining;
    s.avatarRemoved+=removed;
    return removed;
}
static NSUInteger XEHideAvatarViews(UIView *root, XERailState *s, NSUInteger depth) {
    if (!root || depth>12) return 0;
    NSUInteger count=0;
    for (UIView *v in root.subviews) {
        NSString *name=NSStringFromClass(v.class).lowercaseString;
        // 汎用イメージビュー、戻るボタン、タイムラインのアバターには一致させない。
        // このフォールバックは認識済みのネイティブナビゲーションバーの範囲に限定する。
        if ([name containsString:@"tabrootavatar"] ||
            [name containsString:@"avatarbarbutton"] ||
            [name containsString:@"dashbarbutton"]) {
            if (!s.avatarHiddenViews) s.avatarHiddenViews=[NSMapTable weakToStrongObjectsMapTable];
            if (![s.avatarHiddenViews objectForKey:v])
                [s.avatarHiddenViews setObject:@(v.hidden) forKey:v];
            if (!v.hidden) { v.hidden=YES; count++; }
        } else count+=XEHideAvatarViews(v,s,depth+1);
    }
    return count;
}
static void XEFilterAvatarBar(UINavigationBar *bar, XERailState *s) {
    if (!XEAvatarBarEligible(bar,s) || s.avatarBusy) return;
    s.avatarBusy=YES;
    XEFilterAvatarItem(bar.topItem,s);
    XEHideAvatarViews(bar,s,0);
    s.avatarBusy=NO;
}
static void XEWatchAvatarBar(UINavigationBar *bar, XERailState *s) {
    if (!XEAvatarBarEligible(bar,s)) return;
    if (!s.avatarBars) s.avatarBars=[NSHashTable weakObjectsHashTable];
    [s.avatarBars addObject:bar];
    XEWeakRail *box=objc_getAssociatedObject(bar,&XEAvatarBarKey);
    if (box.state!=s) {
        box=[XEWeakRail new]; box.state=s;
        objc_setAssociatedObject(bar,&XEAvatarBarKey,box,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    static NSMutableSet<NSString *> *installed;
    if (!installed) installed=[NSMutableSet new];
    Class cls=object_getClass(bar);
    NSString *name=NSStringFromClass(cls);
    if (![installed containsObject:name]) {
        SEL sel=@selector(layoutSubviews);
        Method method=class_getInstanceMethod(cls,sel);
        if (method && method_getNumberOfArguments(method)==2) {
            IMP old=method_getImplementation(method);
            IMP replacement=imp_implementationWithBlock(^(UINavigationBar *v) {
                XEWeakRail *current=objc_getAssociatedObject(v,&XEAvatarBarKey);
                XERailState *state=current.state;
                if (NSThread.isMainThread) XEFilterAvatarBar(v,state);
                ((void (*)(id,SEL))old)(v,sel);
                if (NSThread.isMainThread) XEFilterAvatarBar(v,state);
            });
            if (!class_addMethod(cls,sel,replacement,method_getTypeEncoding(method)))
                method_setImplementation(class_getInstanceMethod(cls,sel),replacement);
            [installed addObject:name];
        }
    }
    XEFilterAvatarBar(bar,s);
}
static void XERestoreAvatar(XERailState *s) {
    if (!s) return;
    for (UINavigationBar *bar in s.avatarBars) {
        XEWeakRail *box=objc_getAssociatedObject(bar,&XEAvatarBarKey);
        if (box.state==s) objc_setAssociatedObject(bar,&XEAvatarBarKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    for (UINavigationItem *item in s.avatarOriginals) {
        if ([(item.leftBarButtonItems ?: @[]) isEqualToArray:[s.avatarApplied objectForKey:item]])
            item.leftBarButtonItems=[s.avatarOriginals objectForKey:item];
    }
    for (UIView *v in s.avatarHiddenViews) v.hidden=[[s.avatarHiddenViews objectForKey:v] boolValue];
    s.avatarOriginals=nil; s.avatarApplied=nil; s.avatarHiddenViews=nil; s.avatarBars=nil;
}
static void XEUpdateAvatar(XERailState *s) {
    if (!s.applied || s.avatarBusy || XEDashActive(s.owner)) return;
    BOOL profile=NO;
    for (UIView *v in s.tabs) if (XEProfileTab(XENativeTabInBranch(v) ?: v)) { profile=YES; break; }
    if (!profile) { XEAvatarReport=@"profile tab temporarily missing"; return; }
    // 最初に選択されたコントローラだけでなく、実際に表示中のバーを調べる。
    // 画像やボタンのグローバルな抑制はせず、ポストセルの走査もしない。
    NSMutableArray<UIViewController *> *queue=[NSMutableArray array];
    UIViewController *content=XEFindContent(s.owner);
    UINavigationController *primary=XEPrimaryNav(s);
    if (primary) [queue addObject:primary];
    if (content && content!=primary) [queue addObject:content];
    NSHashTable *visited=[NSHashTable weakObjectsHashTable];
    for (NSUInteger i=0;i<queue.count && i<100;i++) {
        UIViewController *vc=queue[i];
        if ([visited containsObject:vc]) continue;
        [visited addObject:vc];
        if (!vc.viewIfLoaded.window || vc.viewIfLoaded.hidden || vc.viewIfLoaded.alpha<0.01 || vc==s.rightGuide) continue;
        if ([vc isKindOfClass:UINavigationController.class]) {
            UINavigationController *nav=(UINavigationController *)vc;
            UINavigationBar *bar=nav.navigationBar;
            if (XEAvatarBarEligible(bar,s)) {
                XEWatchAvatarBar(bar,s);
                if (!s.avatarBusy) {
                    s.avatarBusy=YES;
                    XEFilterAvatarItem(nav.topViewController.navigationItem,s);
                    s.avatarBusy=NO;
                }
            }
        }
        [queue addObjectsFromArray:vc.childViewControllers];
    }
    // ネイティブなカスタムコンテナは UINavigationController の外にバーを配置できる。
    // ビューの走査はヘッダー帯に限定し、スクロールコンテンツで止める。
    NSMutableArray<UIView *> *views=[NSMutableArray array];
    if (s.content) [views addObject:s.content];
    for (NSUInteger i=0;i<views.count && i<200;i++) {
        UIView *v=views[i];
        if (!v.window || v.hidden || v.alpha<0.01 || v==s.rightPanel || [v isKindOfClass:UIScrollView.class]) continue;
        if ([v isKindOfClass:UINavigationBar.class]) {
            if (XEAvatarBarEligible((UINavigationBar *)v,s)) XEWatchAvatarBar((UINavigationBar *)v,s);
            continue;
        }
        CGRect frame=[v convertRect:v.bounds toView:s.content];
        if (CGRectGetMinY(frame)>160) continue;
        [views addObjectsFromArray:v.subviews];
    }
    XEAvatarReport=[NSString stringWithFormat:@"header guard / bars %lu / removed %lu / tracked views %lu",
        (unsigned long)s.avatarBars.count,(unsigned long)s.avatarRemoved,(unsigned long)s.avatarHiddenViews.count];
}
// 稼働中の X コントローラツリーはそのまま保つ。右 Guide だけが X の split 所有者の新しい子になる。
static UIViewController *XEHostForRight(XERailState *s) {
    UIViewController *owner=s.owner;
    UIView *root=owner.viewIfLoaded;
    UIView *surface=s.common;
    if (!root.window || surface.window!=root.window || s.content.superview!=surface ||
        (surface!=root && ![surface isDescendantOfView:root])) return nil;
    return owner;
}

static BOOL XENativeExtendedPaneVisible(UIViewController *owner) {
    UIView *root=owner.viewIfLoaded;
    if (!root.window) return NO;
    id extended=XEGet(owner,@"extendedContentViewController");
    if (![extended isKindOfClass:UIViewController.class]) return NO;
    UIView *view=[(UIViewController *)extended viewIfLoaded];
    if (view.window!=root.window || ![view isDescendantOfView:root]) return NO;
    for (UIView *parent=view;parent && parent!=root;parent=parent.superview)
        if (parent.hidden || parent.alpha<0.01) return NO;
    CGRect visible=CGRectIntersection(root.bounds,[view convertRect:view.bounds toView:root]);
    UIView *primary=XEFindContent(owner).viewIfLoaded;
    if (primary && (view==primary || [view isDescendantOfView:primary])) return NO;
    CGRect center=primary ? [primary convertRect:primary.bounds toView:root] : CGRectZero;
    return !CGRectIsNull(visible) && visible.size.width>=100 && visible.size.height>=100 &&
        CGRectGetMidX(visible)>CGRectGetMidX(root.bounds) &&
        (CGRectIsEmpty(center) || CGRectGetMinX(visible)>=CGRectGetMaxX(center)-2);
}
static id XERightEntry(XERailState *s, NSString *suffix) {
    id delegate=XEGet(s.owner,@"delegate");
    NSMutableArray *sources=[NSMutableArray arrayWithArray:@[delegate ?: NSNull.null,XEGet(delegate,@"appNavigation") ?: NSNull.null,
        s.tabController ?: NSNull.null,XEFindContent(s.owner) ?: NSNull.null]];
    NSMutableArray<UIViewController *> *queue=[NSMutableArray arrayWithObject:s.owner];
    for (NSUInteger i=0;i<queue.count && i<80;i++) {
        UIViewController *vc=queue[i];
        if (![sources containsObject:vc]) [sources addObject:vc];
        [queue addObjectsFromArray:vc.childViewControllers];
    }
    // 表示一覧には下部バーに入りきらなかったタブが欠けていることがある。
    // 稼働中の表示エントリを優先し、次にネイティブな容量制限前の一覧を使う。
    for (id source in [sources copy]) {
        id navigation=XEGet(source,@"appNavigation");
        if (navigation && ![sources containsObject:navigation]) [sources addObject:navigation];
    }
    for (NSString *getter in @[@"visibleTabEntries",@"bottomTabEntriesBeforeCapacity"]) {
        for (id source in sources) {
            id entries=XEGet(source,getter);
            if (![entries isKindOfClass:NSArray.class]) continue;
            for (id entry in entries) {
                NSString *name=NSStringFromClass([entry class]);
                if ([name hasSuffix:suffix]) return entry;
            }
        }
    }
    return nil;
}
static id XEGuideEntry(XERailState *s) { return XERightEntry(s,@"GuideAppNavigationTabEntry"); }
static UIControl *XEComposeControl(UIView *v, UIControlEvents *event, NSUInteger depth) {
    if (!v || depth>6 || v.hidden) return nil;
    if ([v isKindOfClass:UIControl.class]) {
        UIControl *c=(UIControl *)v;
        UIControlEvents events=c.allControlEvents;
        if (events & UIControlEventTouchUpInside) { *event=UIControlEventTouchUpInside; return c; }
        if (events & UIControlEventPrimaryActionTriggered) { *event=UIControlEventPrimaryActionTriggered; return c; }
    }
    for (UIView *child in v.subviews) {
        UIControl *c=XEComposeControl(child,event,depth+1);
        if (c) return c;
    }
    return nil;
}
static void XERestoreRightCompose(XERailState *s) {
    if (s.composeSource && s.composeSource.alpha<0.01) s.composeSource.alpha=s.composeAlpha;
    s.composeSource=nil; s.composeControl=nil; s.composeEvent=0;
    s.rightCompose.hidden=YES;
}
static void XERestorePrimaryClip(XERailState *s) {
    if (s.primaryClipApplied && s.clippedPrimaryView)
        s.clippedPrimaryView.clipsToBounds=s.originalPrimaryClips;
    s.clippedPrimaryView=nil;
    s.primaryClipApplied=NO;
}
static void XERestoreRight(XERailState *s) {
    XERightSwitchRemove(s);
    XERestoreRightCompose(s);
    XERestorePrimaryClip(s);
    XERestoreRightCenter(s);
    UIViewController *host=s.rightHost;
    XEWeakRail *box=objc_getAssociatedObject(host,&XERightKey);
    if (box.state==s) objc_setAssociatedObject(host,&XERightKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    if (s.rightGuide.parentViewController==host && host) {
        [s.rightGuide willMoveToParentViewController:nil];
        [s.rightGuide.viewIfLoaded removeFromSuperview];
        [s.rightGuide removeFromParentViewController];
    }
    objc_setAssociatedObject(s.rightPanel,&XERightPanelKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    [s.rightPanel removeFromSuperview];
    s.rightDivider=nil; s.rightDragging=NO;
    s.rightPanel=nil; s.rightCompose=nil; s.rightSwitcher=nil; s.rightCollapse=nil; s.rightCollapseApplied=NO; s.rightGuide=nil; s.rightHost=nil; s.rightDetailOnly=NO;
    s.guideEntry=nil; s.guideAttempted=NO; s.rightReady=NO; s.rightGeneration++;
    [host.viewIfLoaded setNeedsLayout];
}
static BOOL XENativeDMSelected(XERailState *s) {
    UINavigationController *nav=XEPrimaryNav(s);
    for (Class cls=nav.class;cls;cls=class_getSuperclass(cls)) {
        if ([NSStringFromClass(cls) hasSuffix:@"XChatDMNavigationController"]) return YES;
    }
    return NO;
}
// Native tabs use an on-demand post-detail pane, never a permanent Guide.
static BOOL XERightIsCollapsed(XERailState *s) {
    return !s.nativeTabsOnly && [XEPrefs() boolForKey:XECollapseKey];
}
static BOOL XERightVisible(XERailState *s, UIViewController *host) {
    if (s.nativeTabsOnly && (!s.rightDetailOnly || ![XEPrefs() boolForKey:XESplitEnabledKey])) return NO;
    return host && !XENativeDMSelected(s) && s.applied && (!s.dashSuspended || s.dashOverlayActive) && XEHostForRight(s)==host &&
        s.rightGuide.parentViewController==host && s.rightPanel.superview==s.common &&
        !XENativeExtendedPaneVisible(host) &&
        CGRectGetWidth(s.appliedContent)>=XEMinCenterWidth+XEMinRightWidth;
}
static CGFloat XERightWidth(CGFloat width) {
    return XECalculateRightWidth(width,[XEPrefs() doubleForKey:XERightCustomWidthKey],
                                 (int)[XEPrefs() integerForKey:XERightSizeKey],NO);
}
static CGFloat XERightReservedWidth(XERailState *s) {
    return XECalculateRightWidth(CGRectGetWidth(s.appliedContent),[XEPrefs() doubleForKey:XERightCustomWidthKey],
                                 (int)[XEPrefs() integerForKey:XERightSizeKey],XERightIsCollapsed(s));
}
static void XEApplyCenterFrame(XERailState *s) {
    CGRect frame=s.appliedContent;
    s.rightCenterAdjusted=s.rightReady && XERightVisible(s,s.rightHost);
    if (s.rightCenterAdjusted) {
        frame.size.width-=XERightReservedWidth(s);
        s.rightAppliedCenter=frame;
    }
    XEFrame(s.content,frame);
}
static void XERestoreRightCenter(XERailState *s) {
    if (!s.rightCenterAdjusted) return;
    XERestoreFrame(s.content,s.rightAppliedCenter,s.appliedContent);
    s.rightCenterAdjusted=NO;
}
static UIEdgeInsets XERightInsets(XERailState *s, UIViewController *host) {
    CGRect safe=[host.view convertRect:host.view.safeAreaLayoutGuide.layoutFrame toView:s.common];
    CGRect area=s.appliedContent;
    return UIEdgeInsetsMake(MAX(0,CGRectGetMinY(safe)-CGRectGetMinY(area)),0,
                            MAX(0,CGRectGetMaxY(area)-CGRectGetMaxY(safe)),0);
}
@interface XERailState (XERightResize)
- (void)resizeRight:(UIPanGestureRecognizer *)pan;
- (void)toggleRightCollapse:(UIButton *)sender;
@end
@implementation XERailState (XERightResize)
- (void)toggleRightCollapse:(UIButton *)sender {
    (void)sender;
    if (self.rightDetailOnly) {
        XERestoreRight(self);
        return;
    }
    [XEPrefs() setBool:![XEPrefs() boolForKey:XECollapseKey] forKey:XECollapseKey];
    XELayoutRight(self); [self.rightHost.viewIfLoaded setNeedsLayout];
}
- (void)resizeRight:(UIPanGestureRecognizer *)pan {
    UIViewController *host=self.rightHost;
    if (!host || !self.rightReady || XERightIsCollapsed(self) || !XERightVisible(self,host)) { self.rightDragging=NO; return; }
    if (pan.state==UIGestureRecognizerStateBegan) {
        self.rightDragStart=self.rightPanel.bounds.size.width;
        self.rightDragging=YES;
    }
    if (!self.rightDragging) return;
    if (pan.state==UIGestureRecognizerStateBegan || pan.state==UIGestureRecognizerStateChanged || pan.state==UIGestureRecognizerStateEnded) {
        CGFloat maxWidth=MIN(XEMaxCustomRightWidth,CGRectGetWidth(self.appliedContent)-XEMinCenterWidth);
        CGFloat width=MIN(maxWidth,MAX(XEMinRightWidth,round(self.rightDragStart-[pan translationInView:self.common].x)));
        if (maxWidth>=XEMinRightWidth) {
            [XEPrefs() setDouble:width forKey:XERightCustomWidthKey];
            XELayoutRight(self);
            [host.view setNeedsLayout];
        }
    }
    if (pan.state==UIGestureRecognizerStateEnded || pan.state==UIGestureRecognizerStateCancelled || pan.state==UIGestureRecognizerStateFailed) self.rightDragging=NO;
}
@end
static CGSize (*XEOrigHostSize)(id,SEL,id,CGSize);
static CGSize XEHostSize(id host, SEL cmd, id child, CGSize size) {
    XEWeakRail *box=objc_getAssociatedObject(host,&XERightKey);
    XERailState *s=box.state;
    if (s && (child==s.rightGuide || child==s.rightAlternate) && XERightVisible(s,host)) {
        UIEdgeInsets insets=XERightInsets(s,host);
        CGFloat footer=0; // No synthetic compose footer.
        return CGSizeMake(MAX(1.0,XERightWidth(CGRectGetWidth(s.appliedContent))-1),
                          MAX(1.0,CGRectGetHeight(s.appliedContent)-44.0-insets.top-footer));
    }
    return XEOrigHostSize(host,cmd,child,size);
}
static void XELayoutRight(XERailState *s) {
    UIViewController *host=s.rightHost;
    if (!host || !s.rightGuide || s.rightLayoutBusy) return;
    s.rightLayoutBusy=YES;
    BOOL visible=XERightVisible(s,host);
    if (s.rightPanel.hidden==visible) {
        UIViewController *active=s.rightAlternate ?: s.rightGuide;
        if (!s.rightCollapseApplied) [active beginAppearanceTransition:visible animated:NO];
        s.rightPanel.hidden=!visible;
        if (!s.rightCollapseApplied) [active endAppearanceTransition];
    }
    if (!visible) {
        XERestoreRightCompose(s);
        XERestorePrimaryClip(s);
        XERestoreRightCenter(s);
        s.rightLayoutBusy=NO;
        return;
    }
    CGRect area=s.appliedContent;
    UIView *surface=s.common;
    BOOL collapsed=s.rightReady && XERightIsCollapsed(s);
    CGFloat width=s.rightReady?XERightReservedWidth(s):XERightWidth(area.size.width);
    UIViewController *primary=XEFindContent(host);
    UIView *primaryView=s.content;
    UIEdgeInsets insets=XERightInsets(s,host);
    if (s.rightReady && primaryView.superview==surface) {
        if (s.clippedPrimaryView!=primaryView) {
            XERestorePrimaryClip(s);
            s.clippedPrimaryView=primaryView;
            s.originalPrimaryClips=primaryView.clipsToBounds;
            s.primaryClipApplied=YES;
        }
        primaryView.clipsToBounds=YES;
    }
    XEApplyCenterFrame(s);
    XEFrame(s.rightPanel,CGRectMake(CGRectGetMaxX(area)-width,area.origin.y,width,area.size.height));
    // 新しいネイティブコントローラのテスト中は、タイムラインの背後に保つ。
    // 未確定の空のナビゲーションシェルが表示領域を確保してはならない。
    if (!s.rightReady) {
        if (primaryView.superview==surface) {
            NSUInteger paneIndex=[surface.subviews indexOfObjectIdenticalTo:s.rightPanel];
            NSUInteger primaryIndex=[surface.subviews indexOfObjectIdenticalTo:primaryView];
            if (paneIndex>primaryIndex) [surface insertSubview:s.rightPanel belowSubview:primaryView];
        }
        else s.rightPanel.alpha=0;
        s.rightPanel.userInteractionEnabled=NO;
        XEFrame(s.rightGuide.view,CGRectMake(1,0,width-1,area.size.height));
        s.rightSwitcher.hidden=YES;
        XERestoreRightCompose(s);
        s.rightLayoutBusy=NO;
        return;
    }
    s.rightPanel.alpha=1;
    s.rightPanel.userInteractionEnabled=YES;
    if (surface.subviews.lastObject!=s.rightPanel)
        [surface bringSubviewToFront:s.rightPanel];
    UIViewController *active=s.rightAlternate ?: s.rightGuide;
    if (s.rightCollapseApplied!=collapsed) {
        [active beginAppearanceTransition:!collapsed animated:NO]; active.view.hidden=collapsed; [active endAppearanceTransition]; s.rightCollapseApplied=collapsed;
    }
    s.rightCollapse.hidden=NO;
    NSString *collapseSymbol=s.rightDetailOnly?@"xmark":(collapsed?@"sidebar.right":@"chevron.right");
    [s.rightCollapse setImage:[UIImage systemImageNamed:collapseSymbol] forState:UIControlStateNormal];
    s.rightCollapse.accessibilityLabel=s.rightDetailOnly?@"ポスト詳細を閉じる":(collapsed?@"右側を展開":@"右側を折りたたむ");
    XEFrame(s.rightCollapse,CGRectMake(width-40,insets.top,36,44));
    s.rightDivider.hidden=collapsed; s.rightSwitcher.hidden=collapsed;
    if (collapsed) { XERestoreRightCompose(s); s.rightCompose.hidden=YES; [s.rightPanel bringSubviewToFront:s.rightCollapse]; s.rightLayoutBusy=NO; return; }
    // 独立した Guide からのみ、冗長なアカウントエントリを削除する。
    if ([s.rightGuide isKindOfClass:UINavigationController.class]) {
        UINavigationItem *item=((UINavigationController *)s.rightGuide).topViewController.navigationItem;
        NSArray *items=item.leftBarButtonItems;
        if (items.count) {
            NSMutableArray *remaining=[NSMutableArray array];
            for (UIBarButtonItem *b in items) if (!XEAvatarItem(b)) [remaining addObject:b];
            if (remaining.count!=items.count) item.leftBarButtonItems=remaining;
        }
    }
    // Keep the native composer untouched. The right column owns no composer.
    XERestoreRightCompose(s);
    CGFloat footer=0;
    CGFloat header=44.0+insets.top;
    XEFrame(s.rightSwitcher,CGRectMake(12,insets.top,MAX(1,width-56),44));
    s.rightSwitcher.hidden=NO;
    CGRect body=CGRectMake(1,header,width-1,MAX(0.0,area.size.height-footer-header));
    XEFrame(s.rightGuide.view,body);
    XEFrame(s.rightAlternate.viewIfLoaded,body);
    NSArray *order=s.rightPanel.subviews;
    if (order.count>=3 && (order[order.count-3]!=s.rightSwitcher || order[order.count-2]!=s.rightDivider || order.lastObject!=s.rightCollapse)) {
        for (UIView *control in @[s.rightSwitcher,s.rightDivider,s.rightCollapse]) if (control.superview==s.rightPanel) [s.rightPanel bringSubviewToFront:control];
    }
    XEFrame(s.rightDivider,CGRectMake(0,0,12,area.size.height));
    s.rightLayoutBusy=NO;
}
static void XEInstallRightSizing(Class cls) {
    SEL selector=@selector(sizeForChildContentContainer:withParentContainerSize:);
    if (!XEOrigHostSize && cls && class_getInstanceMethod(cls,selector))
        XEOrigHostSize=(__typeof__(XEOrigHostSize))XEReplace(cls,selector,(IMP)XEHostSize);
}
static BOOL XEGuideHasSurface(UIView *view, NSUInteger depth) {
    if (!view || depth>14 || view.hidden || view.alpha<0.01 ||
        view.bounds.size.width<2 || view.bounds.size.height<2) return NO;
    // 素のナビゲーションバーやそのラベル・ボタンは Guide ページではない。
    if ([view isKindOfClass:UINavigationBar.class]) return NO;
    if ([view isKindOfClass:UISearchBar.class] || [view isKindOfClass:UITextField.class]) return YES;
    if ([view isKindOfClass:UIScrollView.class] && view.bounds.size.height>=40) return YES;
    for (UIView *child in view.subviews) if (XEGuideHasSurface(child,depth+1)) return YES;
    return NO;
}
static BOOL XEDetachedGuideController(id candidate) {
    if (![candidate isKindOfClass:UIViewController.class]) return NO;
    UIViewController *vc=candidate;
    return !vc.parentViewController && !vc.presentingViewController && !vc.viewIfLoaded.window;
}
static BOOL XEActualGuideRoot(id root) {
    return [root isKindOfClass:UIViewController.class] &&
        ![root isKindOfClass:UINavigationController.class] &&
        [NSStringFromClass([root class]) containsString:@"GuideContainerViewController"];
}
static void XEPrepareGuideRoot(UIViewController *guide,id entry,id factory) {
    if (![guide isKindOfClass:UINavigationController.class]) return;
    UINavigationController *nav=(UINavigationController *)guide;
    if (nav.viewControllers.count) return;
    // 独立した切り離し済みインスタンスだけを受け入れる。実際の
    // タブが保持するルートを取得したり、コントローラをネイティブ階層から外したりしない。
    id cached=XEGet(entry,@"rootTabViewController");
    id root=XEGet(factory,@"rootTabViewController");
    if (root!=cached && root!=guide && XEActualGuideRoot(root) && XEDetachedGuideController(root)) {
        [nav setViewControllers:@[root] animated:NO];
        return;
    }
    // エントリ実装によっては、アクセスごとに新しいルートを構築するものがある。
    // 同一性が繰り返される場合はキャッシュ／ネイティブなタブルートを示すため、決して移動しない。
    id fresh=XEGet(entry,@"rootTabViewController");
    if (fresh!=cached && fresh!=guide && XEActualGuideRoot(fresh) && XEDetachedGuideController(fresh)) {
        [nav setViewControllers:@[fresh] animated:NO];
    }
}
static void XEInitializeGuide(UIViewController *guide) {
    Class cls=NSClassFromString(@"T1GuideNavigationController");
    if (!cls || ![guide isKindOfClass:cls] || ![guide isKindOfClass:UINavigationController.class]) return;
    UINavigationController *nav=(UINavigationController *)guide;
    if (nav.viewControllers.count) return;
    // ネイティブなナビゲーションシェルは選択時にタブを初期化する。
    // 実際の左レールタブを選択したり、取り付け済みのコントローラを移動したりしない。
    SEL select=NSSelectorFromString(@"tabWasSelectedWithOptions:");
    Method method=class_getInstanceMethod(guide.class,select);
    char ret[8]={0}, arg[8]={0};
    if (method && method_getNumberOfArguments(method)==3) {
        method_getReturnType(method,ret,sizeof(ret)); method_getArgumentType(method,2,arg,sizeof(arg));
    }
    @try {
        if (ret[0]=='v' && arg[0]=='q') {
            ((void (*)(id,SEL,long long))[guide methodForSelector:select])(guide,select,0LL);
        }
        if (!nav.viewControllers.count) {
            id root=XEGet(guide,@"primaryContentViewController");
            if ([root isKindOfClass:UIViewController.class] && root!=guide &&
                ![root isKindOfClass:UINavigationController.class] &&
                ![root parentViewController] && ![root presentingViewController] && ![root viewIfLoaded].window &&
                [NSStringFromClass([root class]) containsString:@"Guide"]) {
                [nav setViewControllers:@[root] animated:NO];
            }
        }
    } @catch(NSException *e) {
        (void)e;
    }
}
static BOOL XEGuideContentReady(UIViewController *guide) {
    // シェルではなく、実際のナビゲーションコンテンツだけを対象にする。
    if ([guide isKindOfClass:UINavigationController.class]) {
        UINavigationController *nav=(UINavigationController *)guide;
        UIViewController *top=nav.topViewController;
        return top && XEGuideHasSurface(top.viewIfLoaded,0);
    }
    for (UIViewController *child in guide.childViewControllers)
        if (XEGuideHasSurface(child.viewIfLoaded,0)) return YES;
    return NO;
}
// 読み込み済みのネイティブ画面を直ちに確認し、その後は上限のある
// 軽量な再試行を使う。準備できた列を2.5秒隠し続けない。
static void XECheckGuideProgress(XERailState *s, NSUInteger generation, NSTimeInterval began) {
    if (!s || s.rightGeneration!=generation || !s.rightGuide || !s.applied ||
        s.rightPanel.hidden || s.rightReady) return;
    UIViewController *guide=s.rightGuide;
    NSTimeInterval elapsed=NSProcessInfo.processInfo.systemUptime-began;
    if (XEGuideContentReady(guide)) {
        s.rightReady=YES;
        [UIView performWithoutAnimation:^{ XELayoutRight(s); }];
        return;
    }
    if (elapsed>=5.0) {
        UIViewController *host=s.rightHost;
        id entry=s.guideEntry;
        XERestoreRight(s);
        s.guideEntry=entry; s.guideAttempted=YES;
        [host.viewIfLoaded setNeedsLayout];
        return;
    }
    // ポーリングごとにレイアウトを強制したり、追加のネットワークリクエストを起こしたりしない。
    NSTimeInterval interval=MIN(elapsed<1.0?0.10:0.25,5.0-elapsed);
    __weak XERailState *weak=s;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW,(int64_t)(interval*NSEC_PER_SEC)),dispatch_get_main_queue(),^{
        XECheckGuideProgress(weak,generation,began);
    });
}
static void XECheckGuide(XERailState *s) {
    if (!s || s.rightReady) return;
    NSUInteger generation=++s.rightGeneration;
    XECheckGuideProgress(s,generation,NSProcessInfo.processInfo.systemUptime);
}
static NSDictionary<NSString *,NSString *> *XERightKinds(void) {
    return @{@"通知":@"NotificationsAppNavigationTabEntry"};
}
static void XERightSwitchRemove(XERailState *s) {
    s.rightSwitchGeneration++;
    UIViewController *alternate=s.rightAlternate;
    if (alternate) {
        BOOL visible=!s.rightPanel.hidden && !alternate.viewIfLoaded.hidden;
        if (visible) [alternate beginAppearanceTransition:NO animated:NO];
        [alternate willMoveToParentViewController:nil];
        [alternate.viewIfLoaded removeFromSuperview];
        if (visible) [alternate endAppearanceTransition];
        [alternate removeFromParentViewController];
        s.rightAlternate=nil;
        if (visible && s.rightGuide.parentViewController==s.rightHost) {
            [s.rightGuide beginAppearanceTransition:YES animated:NO];
            s.rightGuide.view.hidden=NO;
            [s.rightGuide endAppearanceTransition];
        } else s.rightGuide.viewIfLoaded.hidden=s.rightCollapseApplied;
    }
    s.rightSelection=@"トレンド";
    [s.rightSwitcher setTitle:@"トレンド ▾" forState:UIControlStateNormal];
}
static void XERightSwitchFailure(XERailState *s, NSString *name) {
    [s.rightSwitcher setTitle:[NSString stringWithFormat:@"%@ ▾",s.rightSelection ?: @"トレンド"] forState:UIControlStateNormal];
    UIViewController *host=s.rightHost;
    if (!host || !host.viewIfLoaded.window || host.presentedViewController) return;
    UIAlertController *alert=[UIAlertController alertControllerWithTitle:@"表示できません" message:[NSString stringWithFormat:@"%@の独立した純正画面を開けませんでした。現在の表示を維持します。",name] preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleCancel handler:nil]];
    [host presentViewController:alert animated:YES completion:nil];
}
static BOOL XERightIndependent(id candidate,id cached) {
    if (!XEDetachedGuideController(candidate) || candidate==cached) return NO;
    if ([candidate isKindOfClass:UINavigationController.class]) {
        UINavigationController *nav=candidate;
        if (!nav.viewControllers.count) return NO;
        for (UIViewController *vc in nav.viewControllers) if (vc==cached || vc.viewIfLoaded.window || (vc.parentViewController && vc.parentViewController!=nav)) return NO;
    }
    return YES;
}
// ネイティブな選択は、想定タイプの新しい切り離し済みナビゲーションシェルでのみ許可する。
// 中央タブを選択したり、キャッシュ済みルートを移動したりしない。
static BOOL XERightExpectedNav(UINavigationController *nav, NSString *name) {
    NSDictionary *names=@{@"通知":@"NotificationsNavigationController"};
    NSString *suffix=names[name];
    if (!suffix) return NO;
    for (Class cls=nav.class;cls;cls=class_getSuperclass(cls))
        if ([NSStringFromClass(cls) hasSuffix:suffix]) return YES;
    return NO;
}
static UIViewController *XERightPrepareCandidate(id fresh, id cached, id entry, id factory,
                                                 XERailState *s, NSString *name) {
    if (!XEDetachedGuideController(fresh) || fresh==cached || fresh==s.rightHost ||
        fresh==s.rightGuide || fresh==s.rightAlternate || fresh==XEPrimaryNav(s)) return nil;
    UIViewController *candidate=fresh;
    if ([candidate isKindOfClass:UINavigationController.class]) {
        UINavigationController *nav=(UINavigationController *)candidate;
        if (!nav.viewControllers.count && XERightExpectedNav(nav,name)) {
            id root=XEGet(factory,@"rootTabViewController");
            if (root==cached || !XEDetachedGuideController(root)) root=XEGet(entry,@"rootTabViewController");
            if (root!=fresh && root!=cached && XEDetachedGuideController(root) &&
                ![root isKindOfClass:UINavigationController.class])
                [nav setViewControllers:@[root] animated:NO];
            if (!nav.viewControllers.count) {
                // これは切り離し済みコントローラ自身のネイティブな選択コールバック。
                SEL sel=NSSelectorFromString(@"tabWasSelectedWithOptions:");
                Method method=class_getInstanceMethod(nav.class,sel);
                char ret[8]={0},arg[8]={0};
                if (method && method_getNumberOfArguments(method)==3) {
                    method_getReturnType(method,ret,sizeof(ret));
                    method_getArgumentType(method,2,arg,sizeof(arg));
                    if (ret[0]=='v' && (arg[0]=='q'||arg[0]=='Q'))
                        ((void (*)(id,SEL,NSUInteger))[nav methodForSelector:sel])(nav,sel,0);
                }
            }
        }
    }
    if (!XERightIndependent(candidate,cached)) return nil;
    [candidate loadViewIfNeeded];
    return XERightIndependent(candidate,cached) ? candidate:nil;
}
static void XERightSelect(XERailState *s, NSString *name) {
    if (!s || !s.rightReady || s.rightPanel.hidden || [XEPrefs() boolForKey:XECollapseKey] || s.dashSuspended || !XERightVisible(s,s.rightHost)) return;
    if ([name isEqualToString:@"トレンド"]) { XERightSwitchRemove(s); XELayoutRight(s); return; }
    if ([name isEqualToString:s.rightSelection]) return;
    NSString *suffix=XERightKinds()[name];
    if (!suffix) return;
    id entry=XERightEntry(s,suffix);
    if (!entry) { XERightSwitchFailure(s,name); return; }
    UIViewController *host=s.rightHost;
    UIViewController *candidate=nil;
    @try {
        id cached=XEGet(entry,@"rootTabViewController");
        id factory=XEGet(entry,@"contentControllerFactory");
        id fresh=XEGet(entry,@"createContentController");
        candidate=XERightPrepareCandidate(fresh,cached,entry,factory,s,name);
        if (!candidate) {
            id other=XEGet(factory,@"createContentController");
            if (other!=fresh) candidate=XERightPrepareCandidate(other,cached,entry,factory,s,name);
        }
    } @catch (NSException *e) { NSLog(@"[XEnhanced] right factory: %@",e.name); }
    if (!candidate) { XERightSwitchFailure(s,name); return; }
    if (!XERightVisible(s,host) || s.rightHost!=host) return;
    // 新しい独立コントローラが使えるまで guide を保つ。メインタブは決して移動しない。
    XERightSwitchRemove(s);
    UIViewController *guide=s.rightGuide;
    [guide beginAppearanceTransition:NO animated:NO];
    guide.view.hidden=YES;
    [guide endAppearanceTransition];
    s.rightAlternate=candidate;
    s.rightSelection=name;
    [host addChildViewController:candidate];
    [candidate loadViewIfNeeded];
    candidate.view.frame=guide.view.frame;
    [candidate beginAppearanceTransition:YES animated:NO];
    [s.rightPanel addSubview:candidate.view];
    [candidate didMoveToParentViewController:host];
    [candidate endAppearanceTransition];
    [s.rightSwitcher setTitle:[NSString stringWithFormat:@"%@ ▾",name] forState:UIControlStateNormal];
    XELayoutRight(s);
    [candidate.view setNeedsLayout];
    [candidate.view layoutIfNeeded];
    // 空のナビゲーションシェルは役に立たない。ネイティブコンテンツの読み込みに上限付きの時間を与える。
    NSUInteger generation=++s.rightSwitchGeneration;
    __weak XERailState *weak=s;
    __weak UIViewController *weakCandidate=candidate;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW,5*NSEC_PER_SEC),dispatch_get_main_queue(),^{
        XERailState *state=weak;
        UIViewController *current=weakCandidate;
        if (!state || !current || state.rightSwitchGeneration!=generation || state.rightAlternate!=current) return;
        UIViewController *top=[current isKindOfClass:UINavigationController.class] ? ((UINavigationController *)current).topViewController : current;
        if (!top || !top.viewIfLoaded || (top.viewIfLoaded.subviews.count==0 && ![top.viewIfLoaded isKindOfClass:UIScrollView.class])) {
            XERightSwitchRemove(state); XELayoutRight(state); XERightSwitchFailure(state,name);
        }
    });
}
static UIButton *XERightMakeSwitcher(XERailState *s) {
    UIButton *button=[UIButton buttonWithType:UIButtonTypeSystem];
    [button setTitle:@"トレンド ▾" forState:UIControlStateNormal];
    button.titleLabel.font=[UIFont boldSystemFontOfSize:15];
    button.accessibilityLabel=@"右カラムの切り替え";
    __weak XERailState *weak=s;
    NSMutableArray *actions=[NSMutableArray array];
    for (NSString *name in @[@"トレンド",@"通知"]) {
        [actions addObject:[UIAction actionWithTitle:name image:nil identifier:nil handler:^(__kindof UIAction *action){ (void)action; XERightSelect(weak,name); }]];
    }
    button.menu=[UIMenu menuWithTitle:@"" children:actions];
    button.showsMenuAsPrimaryAction=YES;
    return button;
}
@interface XERightPanelView : UIView
@property(nonatomic,weak) UIView *centerView;
@end

@implementation XERightPanelView
- (BOOL)pointInside:(CGPoint)point withEvent:(UIEvent *)event {
    if (![super pointInside:point withEvent:event]) return NO;
    UIView *parent=self.superview;
    UIView *center=self.centerView;
    return !parent || center.superview!=parent ||
        !CGRectContainsPoint(center.frame,[self convertPoint:point toView:parent]);
}
@end

static void XEAttachRightController(XERailState *state, UIViewController *host, UIViewController *guide, BOOL detailOnly) {
    XERightPanelView *panel=[XERightPanelView new];
    panel.centerView=state.content;
    panel.backgroundColor=UIColor.systemBackgroundColor; panel.clipsToBounds=YES;
    panel.hidden=YES;
    state.rightDetailOnly=detailOnly;
    state.rightReady=detailOnly;
    state.rightHost=host; state.rightGuide=guide; state.rightPanel=panel; state.rightCompose=nil;
    // factory の子に、初回表示前に使えるジオメトリを与える。
    CGRect area=state.appliedContent;
    CGFloat width=XERightWidth(area.size.width);
    panel.frame=CGRectMake(CGRectGetMaxX(area)-width,CGRectGetMinY(area),width,area.size.height);
    [host addChildViewController:guide];
    [guide loadViewIfNeeded];
    guide.view.frame=CGRectMake(1,0,width-1,area.size.height);
    guide.view.autoresizingMask=UIViewAutoresizingFlexibleWidth|UIViewAutoresizingFlexibleHeight;
    [panel addSubview:guide.view];
    state.rightSelection=detailOnly?@"ポスト詳細":@"トレンド";
    state.rightSwitcher=XERightMakeSwitcher(state); state.rightSwitcher.hidden=YES;
    if (detailOnly) {
        [state.rightSwitcher setTitle:@"ポスト詳細" forState:UIControlStateNormal];
        state.rightSwitcher.menu=nil;
        state.rightSwitcher.userInteractionEnabled=NO;
        state.rightSwitcher.accessibilityLabel=@"ポスト詳細";
    }
    [panel addSubview:state.rightSwitcher];
    state.rightCollapse=[UIButton buttonWithType:UIButtonTypeSystem]; state.rightCollapse.hidden=YES;
    [state.rightCollapse addTarget:state action:@selector(toggleRightCollapse:) forControlEvents:UIControlEventTouchUpInside]; [panel addSubview:state.rightCollapse];
    UIView *divider=[[UIView alloc] initWithFrame:CGRectMake(0,0,12,area.size.height)];
    divider.backgroundColor=UIColor.clearColor;
    UIView *line=[[UIView alloc] initWithFrame:CGRectMake(0,0,1,area.size.height)];
    line.backgroundColor=UIColor.separatorColor; line.userInteractionEnabled=NO;
    line.autoresizingMask=UIViewAutoresizingFlexibleHeight;
    [divider addSubview:line];
    UIPanGestureRecognizer *resize=[[UIPanGestureRecognizer alloc] initWithTarget:state action:@selector(resizeRight:)];
    resize.maximumNumberOfTouches=1; [divider addGestureRecognizer:resize];
    [panel addSubview:divider]; state.rightDivider=divider;
    XEWeakRail *panelBox=[XEWeakRail new]; panelBox.state=state;
    objc_setAssociatedObject(panel,&XERightPanelKey,panelBox,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    [state.common addSubview:panel]; [guide didMoveToParentViewController:host];
    XEWeakRail *box=[XEWeakRail new]; box.state=state;
    objc_setAssociatedObject(host,&XERightKey,box,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    [host.view setNeedsLayout]; XELayoutRight(state);
    [guide.view setNeedsLayout]; [guide.view layoutIfNeeded];
}

static void XEUpdateRight(XERailState *s) {
    if (!s.applied || XEDashActive(s.owner)) return;
    if (s.nativeTabsOnly) {
        // Keep the center association alive for routing, but create no Guide.
        // Only XERouteConversation may attach a detail-only right controller.
        if (s.rightGuide && (!s.rightDetailOnly || ![XEPrefs() boolForKey:XESplitEnabledKey])) {
            XERestoreRight(s);
        }
        if (s.rightGuide) {
            if (s.rightGuide.parentViewController!=XEHostForRight(s)) XERestoreRight(s);
            else XELayoutRight(s);
        }
        return;
    }
    UIViewController *host=XEHostForRight(s);
    if (!host) return;
    if (XENativeDMSelected(s)) { if (s.rightGuide) XELayoutRight(s); return; }
    if (CGRectGetWidth(s.appliedContent)<XEMinCenterWidth+XEMinRightWidth) {
        if (s.rightGuide) XELayoutRight(s);
        return;
    }
    if (s.rightHost && s.rightHost!=host) XERestoreRight(s);
    if (s.rightGuide) {
        if (s.rightGuide.parentViewController!=host) { XERestoreRight(s); return; }
        BOOL wasHidden=s.rightPanel.hidden;
        XELayoutRight(s);
        if (wasHidden && !s.rightPanel.hidden && !s.rightReady) XECheckGuide(s);
        return;
    }
    if (s.guideQueued || XENativeExtendedPaneVisible(host)) return;
    id entry=XEGuideEntry(s);
    if (!entry) return;
    if (s.guideAttempted && s.guideEntry==entry) return;
    s.guideAttempted=YES; s.guideEntry=entry; s.guideQueued=YES;
    __weak XERailState *weak=s;
    dispatch_async(dispatch_get_main_queue(), ^{
        XERailState *state=weak; if (!state) return; state.guideQueued=NO;
        if (!state.applied || state.nativeTabsOnly || ![XEPrefs() boolForKey:XELayoutKey] || state.rightGuide || XEHostForRight(state)!=host || XENativeExtendedPaneVisible(host) ||
            CGRectGetWidth(state.appliedContent)<XEMinCenterWidth+XEMinRightWidth ||
            state.nativeTabsOnly==[XEPrefs() boolForKey:XELayoutKey]) { state.guideAttempted=NO; return; }
        // ネイティブ factory に新しいコントローラを求める。既存タブは決して切り離さない。
        id factory=XEGet(entry,@"contentControllerFactory");
        id candidate=nil;
        @try {
            candidate=XEGet(entry,@"createContentController");
            if (!candidate && factory) candidate=XEGet(factory,@"createContentController");
        } @catch(NSException *e) { (void)e; return; }
        if (![candidate isKindOfClass:UIViewController.class]) return;
        UIViewController *guide=candidate;
        if (guide.parentViewController || guide.presentingViewController || guide.viewIfLoaded.window || guide==XEPrimaryNav(state)) {
            return;
        }
        // ネイティブ factory は稼働中アカウントの Guide エントリの範囲に限定される。
        // ナビゲーションシェルだけでは不十分。独立したルートを試す。
        @try { XEPrepareGuideRoot(guide,entry,factory); }
        @catch(NSException *e) { (void)e; }
        if (XEActualGuideRoot(guide)) guide=[[UINavigationController alloc] initWithRootViewController:guide];
        XEAttachRightController(state,host,guide,NO);
        XEInitializeGuide(guide);
        [guide.view setNeedsLayout]; [guide.view layoutIfNeeded];
        XECheckGuide(state);
    });
}
static CGFloat XEPreferredRailWidth(CGFloat available) {
    CGFloat preferred=[XEPrefs() doubleForKey:XELeftWidthKey];
    if (!isfinite(preferred) || preferred<XEMinLeftWidth || preferred>XEMaxLeftWidth) preferred=80.0;
    return MAX(XEMinLeftWidth,MIN(round(preferred),available-XEMinCenterWidth-XEMinRightWidth));
}
// Right pane owns only the native content rectangle in this mode. The native
// tab bar, its subviews and gestures are not resized or masked.
static void XENativeBottomTabsRight(UIViewController *owner, XERailState *s) {
    UIView *host=owner.viewIfLoaded;
    UIViewController *tab=XEFindTabController(owner);
    UIView *native=XEFindContent(owner).viewIfLoaded, *nativeBar=tab.viewIfLoaded;
    UIView *common=XECommonAncestor(native,nativeBar,host);
    UIView *content=XEBranch(native,common), *bar=XEBranch(nativeBar,common);
    if (!common || !content || !bar || content==bar || !CGAffineTransformIsIdentity(content.transform)) {
        if (s.applied) XERestoreRail(s);
        return;
    }
    if (s.applied && (s.content!=content || s.common!=common || s.bar!=bar || s.tabController!=tab)) XERestoreRail(s);
    CGRect area=content.frame;
    if (s.applied && s.rightCenterAdjusted && XEFrameNear(area,s.rightAppliedCenter)) area=s.appliedContent;
    if (CGRectGetWidth(area)<XEMinCenterWidth+XEMinRightWidth || CGRectGetHeight(area)<250) {
        XERestoreRail(s); return;
    }
    if (!s) {
        s=[XERailState new];
        objc_setAssociatedObject(owner,&XERailKey,s,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    s.owner=owner; s.tabController=tab; s.common=common; s.content=content; s.bar=bar;
    s.nativeTabsOnly=YES; s.applied=YES; s.dashSuspended=NO;
    s.originalContent=area; s.appliedContent=area;
    s.originalBar=bar.frame; s.appliedBar=bar.frame;
    if (!XEPinnedRails) XEPinnedRails=[NSHashTable weakObjectsHashTable];
    [XEPinnedRails addObject:s];
    XEWeakRail *box=[XEWeakRail new]; box.state=s;
    objc_setAssociatedObject(content,&XEPrimaryColumnKey,box,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    s.busy=YES;
    XEUpdateRight(s);
    s.busy=NO;
    XEStatus(@"native bottom tabs / on-demand detail pane");
}
static void XENativeRail(UIViewController *owner) {
    XESplitPasses++;
    XERailState *s=objc_getAssociatedObject(owner,&XERailKey);
    if (s.busy) return;
    UIView *host=owner.viewIfLoaded;
    BOOL desktop=[XEPrefs() boolForKey:XELayoutKey];
    if (s.applied && s.nativeTabsOnly==desktop) {
        s.dashSuspended=NO; XERestoreRail(s);
    }
    if (owner.traitCollection.userInterfaceIdiom!=UIUserInterfaceIdiomPad ||
        !host.window || CGRectGetWidth(host.bounds)<XEMinDesktopWidth) {
        XEStatus([NSString stringWithFormat:@"画面条件: width %.0f / window %@",host.bounds.size.width,host.window?@"yes":@"no"]);
        s.dashSuspended=NO;
        XERestoreRail(s); return;
    }
    if (XENativeExtendedPaneVisible(owner)) {
        s.dashSuspended=NO;
        XERestoreRail(s);
        XEStatus(@"X本体の詳細カラムを表示中");
        return;
    }
    if (!desktop) {
        if (XEDashActive(owner)) {
            s.dashSuspended=YES;
            if (s.rightGuide) XELayoutRight(s);
            return;
        }
        XENativeBottomTabsRight(owner,s); return;
    }
    s.nativeTabsOnly=NO;
    if (XEDashActive(owner)) {
        // Dash でレール、その設定ターゲット、Guide を破棄しない。
        s.dashSuspended=YES;
        BOOL overlay=XEDashOverlay(s);
        XEMaskRailForDash(s,!overlay);
        if (overlay) XEEnforceRailFrames(s);
        else if (s.rightPanel) XELayoutRight(s);
        XEStatus(overlay?@"Dash: native overlay / desktop retained":(s.applied?@"Dash: native fallback":@"Dash: 初期配置待機"));
        return;
    }
    BOOL resumed=s.dashSuspended;
    XEDashRestoreOverlay(s);
    s.dashSuspended=NO;
    XEMaskRailForDash(s,NO);
    s.settings.hidden=NO;
    if (s.applied && s.common.window &&
        fabs(CGRectGetWidth(s.appliedBar)-XEPreferredRailWidth(CGRectGetWidth(s.common.bounds)))>0.5) {
        XERestoreRail(s);
        resumed=NO;
    }
    // 最後に検証したデスクトップジオメトリを再開する。
    // 既に縦型のバーを、新しく見つけた横型タブバーとして扱わない。
    if (resumed && s.applied && s.common.window && s.bar.superview==s.common &&
        s.content.superview==s.common && XEFrameNear(s.common.bounds,
            CGRectMake(s.appliedBar.origin.x,s.appliedBar.origin.y,
            s.appliedBar.size.width+s.appliedContent.size.width,s.appliedBar.size.height)) &&
        CGAffineTransformIsIdentity(s.bar.transform) && CGAffineTransformIsIdentity(s.content.transform)) {
        XEEnforceRailFrames(s);
        XEScheduleRailRefresh(s);
        XEStatus(@"Dash: 左レールと設定を復帰");
        return;
    }
    UIViewController *contentController=XEFindContent(owner);
    UIViewController *tabController=XEFindTabController(owner);
    UIView *nativeContent=contentController.viewIfLoaded, *nativeBar=tabController.viewIfLoaded;
    NSArray<UIView *> *tabs=XETabs(tabController);
    if (!nativeContent || !nativeBar || !tabs.count || nativeBar.hidden || nativeBar.alpha<0.01) {
        id rawTabs=[tabController respondsToSelector:@selector(tabViews)] ? [(id<XENativeTabBar>)tabController tabViews] : nil;
        NSUInteger rawCount=[rawTabs isKindOfClass:NSArray.class] ? [rawTabs count] : 0;
        XEStatus([NSString stringWithFormat:@"native content=%@ bar=%@ tabs=%lu/%lu visible=%@",
            nativeContent?NSStringFromClass(nativeContent.class):@"missing",
            nativeBar?NSStringFromClass(nativeBar.class):@"missing",(unsigned long)tabs.count,(unsigned long)rawCount,
            nativeBar && !nativeBar.hidden && nativeBar.alpha>=0.01?@"yes":@"no"]);
        if (s.applied && s.common.window && s.bar.superview==s.common && s.content.superview==s.common &&
            s.tabController==tabController && XEFrameNear(s.common.bounds,CGRectMake(s.appliedBar.origin.x,s.appliedBar.origin.y,
            s.appliedBar.size.width+s.appliedContent.size.width,s.appliedBar.size.height))) {
            XEEnforceRailFrames(s); XEScheduleRailRefresh(s); return;
        }
        XERestoreRail(s); return;
    }
    UIView *common=XECommonAncestor(nativeContent,nativeBar,host);
    UIView *content=XEBranch(nativeContent,common), *bar=XEBranch(nativeBar,common);
    if (!common || !content || !bar || content==bar) {
        if (XECanRetainRail(s) && XEAttachedRailTabs(s) && s.tabController==tabController) {
            XEEnforceRailFrames(s); XEScheduleRailRefresh(s);
            XEStatus(@"stable rail: temporary common-parent lookup failure"); return;
        }
        XEStatus(@"コンテンツとタブの共通親が見つからない"); XERestoreRail(s); return;
    }
    UIView *parent=tabs.firstObject.superview;
    if (parent!=bar && ![parent isDescendantOfView:bar]) {
        if (XECanRetainRail(s) && XEAttachedRailTabs(s) && s.tabController==tabController) {
            XEEnforceRailFrames(s); XEScheduleRailRefresh(s);
            XEStatus(@"stable rail: temporary tab-parent lookup failure"); return;
        }
        XEStatus(@"タブの親がbarの外にある"); XERestoreRail(s); return;
    }
    if (s.applied && (s.content!=content || s.bar!=bar || s.tabController!=tabController))
        XERestoreRail(s);
    // 元のタブレイアウトは、ラッパーが既に縦型の状態で再実行されることがある。
    // 適用済みレールを無効な下部バーとして解釈し直さない。
    if (s.applied && s.common==common && s.bar==bar && s.content==content &&
        s.tabController==tabController && common.window &&
        CGAffineTransformIsIdentity(bar.transform) && CGAffineTransformIsIdentity(content.transform) &&
        XEFrameNear(common.bounds,CGRectMake(s.appliedBar.origin.x,s.appliedBar.origin.y,
            s.appliedBar.size.width+s.appliedContent.size.width,s.appliedBar.size.height))) {
        XEEnforceRailFrames(s);
        XEUpdateAvatar(s);
        XEUpdateRight(s);
        XEScheduleRailRefresh(s);
        XEStatus(@"stable rail: existing geometry retained");
        return;
    }
    CGRect cb=content.frame, bb=bar.frame;
    if (s.applied && (XEFrameNear(cb,s.appliedContent) || (s.rightCenterAdjusted && XEFrameNear(cb,s.rightAppliedCenter)))) cb=s.originalContent;
    if (s.applied && XEFrameNear(bb,s.appliedBar)) bb=s.originalBar;
    CGRect area=common.bounds;
    CGFloat aw=CGRectGetWidth(area), ah=CGRectGetHeight(area);
    CGFloat overlap=MIN(CGRectGetMaxX(area),CGRectGetMaxX(bb))-MAX(CGRectGetMinX(area),CGRectGetMinX(bb));
    BOOL axisAligned=CGAffineTransformIsIdentity(content.transform) &&
                     CGAffineTransformIsIdentity(bar.transform);
    // 共通の祖先が両分岐のフレーム座標系を所有する。回転中は
    // content.frame のサイズが前向きのままの場合がある。
    // 古いフレームを union したり、frame で変形済みビューをリサイズしたりしない。
    if (!axisAligned || aw<XEMinDesktopWidth || ah<300 ||
        CGRectGetWidth(cb)<300 || CGRectGetHeight(cb)<250 ||
        CGRectGetWidth(bb)<100 || CGRectGetHeight(bb)<1 ||
        overlap<CGRectGetWidth(bb)*0.75 ||
        CGRectGetMinY(bb)<CGRectGetMidY(area) ||
        CGRectGetMinY(bb)>CGRectGetMaxY(area)+24 ||
        CGRectGetMaxY(bb)>CGRectGetMaxY(area)+48 ||
        CGRectGetHeight(bb)>180) {
        XEStatus([NSString stringWithFormat:@"配置条件: parent bounds %@ / content %@ / bar %@ / host %@ / transforms %@ / scene %ld",
            NSStringFromCGRect(area),NSStringFromCGRect(cb),NSStringFromCGRect(bb),
            NSStringFromCGRect(host.bounds),axisAligned?@"identity":@"nonidentity",
            (long)host.window.windowScene.interfaceOrientation]);
        XERestoreRail(s); return;
    }
    if (!s) {
        s=[XERailState new];
        objc_setAssociatedObject(owner,&XERailKey,s,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    s.owner=owner; s.content=content; s.bar=bar; s.common=common; s.tabController=tabController;
    s.originalContent=cb; s.originalBar=bb;
    CGFloat rail=XEPreferredRailWidth(aw);
    s.appliedBar=CGRectMake(CGRectGetMinX(area),CGRectGetMinY(area),rail,CGRectGetHeight(area));
    s.appliedContent=CGRectMake(CGRectGetMinX(area)+rail,CGRectGetMinY(area),
        CGRectGetWidth(area)-rail,CGRectGetHeight(area));
    s.applied=YES;
    if (!XEPinnedRails) XEPinnedRails=[NSHashTable weakObjectsHashTable];
    [XEPinnedRails addObject:s];
    s.busy=YES;
    XEWeakRail *centerBox=[XEWeakRail new];
    centerBox.state=s;
    objc_setAssociatedObject(s.content,&XEPrimaryColumnKey,centerBox,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    objc_setAssociatedObject(tabController,&XETabRailKey,s,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    XEFrame(bar,s.appliedBar);
    if (!XEReflowTabs(s)) {
        s.busy=NO;
        XEStatus([@"ネイティブタブの縦配置失敗: " stringByAppendingString:XEReflowReason]);
        XERestoreRail(s); return;
    }
    XEApplyCenterFrame(s);
    XEUpdateAvatar(s);
    XEUpdateRight(s);
    XEAnchorNativeCompose(s);
    XEBringSettings(s);
    s.busy=NO; s.refreshFailures=0;
    XEDashCaptureClosed(s);
    XEStatus([NSString stringWithFormat:@"左レール適用: %lu tabs / parent %@ / content %@ / bar %@",(unsigned long)tabs.count,NSStringFromCGRect(area),NSStringFromCGRect(s.appliedContent),NSStringFromCGRect(s.appliedBar)]);
}
// 変更は3つのネイティブ Dash pan recognizer だけに限定する。
// スクロールビューの pan、ページングジェスチャ、ナビゲーションの戻るジェスチャは変更しない。
static char XEDashSwipeStateKey;
static void (*XEOrigDashGestureUpdate)(UIViewController *,SEL);
static BOOL XEDashSwipeShouldBlock(UIViewController *vc) {
    UIView *view=vc.viewIfLoaded;
    return [XEPrefs() boolForKey:XELayoutKey] &&
        vc.traitCollection.userInterfaceIdiom==UIUserInterfaceIdiomPad &&
        view.window && CGRectGetWidth(view.bounds)>=XEMinDesktopWidth;
}
static void XEDashSwipeApply(UIViewController *vc, BOOL nativeUpdated) {
    if (!XEOrigDashGestureUpdate) { XEDashSwipeReport=@"native updater unavailable"; return; }
    if (!XEDashSwipeShouldBlock(vc)) {
        BOOL wasBlocked=[objc_getAssociatedObject(vc,&XEDashSwipeStateKey) boolValue];
        objc_setAssociatedObject(vc,&XEDashSwipeStateKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        // デスクトップモード以外での適格性はアプリが所有する。ネイティブな状態を
        // 一度だけ再計算し、無効化されたかもしれないジェスチャを盲目的に有効化しない。
        if (wasBlocked && !nativeUpdated && XEOrigDashGestureUpdate)
            XEOrigDashGestureUpdate(vc,NSSelectorFromString(@"private_updateDashGestureRecognizersEnabled"));
        XEDashSwipeReport=@"native / desktop inactive";
        return;
    }
    static const char *names[]={"_dashPanContentGestureRecognizer",
        "_dashScreenEdgePanGestureRecognizer", "_dashScreenSecondaryEdgePanGestureRecognizer"};
    NSUInteger found=0, enabled=0;
    for (NSUInteger i=0;i<sizeof(names)/sizeof(names[0]);i++) {
        Ivar ivar=class_getInstanceVariable(object_getClass(vc),names[i]);
        const char *type=ivar?ivar_getTypeEncoding(ivar):NULL;
        if (!type || type[0]!='@') continue;
        id value=object_getIvar(vc,ivar);
        if (![value isKindOfClass:UIPanGestureRecognizer.class]) continue;
        UIPanGestureRecognizer *gesture=value;
        found++;
        if (gesture.enabled) { enabled++; gesture.enabled=NO; }
    }
    if (found) objc_setAssociatedObject(vc,&XEDashSwipeStateKey,@YES,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    XEDashSwipeReport=[NSString stringWithFormat:@"blocked %lu/3 / just disabled %lu / update hook %@",
        (unsigned long)found,(unsigned long)enabled,XEOrigDashGestureUpdate?@"OK":@"missing"];
}
static void XEDashGestureUpdate(UIViewController *vc,SEL cmd) {
    XEOrigDashGestureUpdate(vc,cmd);
    XEDashSwipeApply(vc,YES);
}
static void XERouteRepairMountedDetail(XERailState *state);
static void XESplitLayout(UIViewController *vc,SEL cmd) {
    XEOrigSplitLayout(vc,cmd);
    XEDashSwipeApply(vc,NO);
    XENativeRail(vc);
    XERouteRepairMountedDetail(objc_getAssociatedObject(vc,&XERailKey));
    // 遷移途中のジオメトリへの上限付きフォローアップ。
    if (!((XERailState *)objc_getAssociatedObject(vc,&XERailKey)).applied &&
        !objc_getAssociatedObject(vc,&XERetryKey) && vc.viewIfLoaded.window &&
        vc.traitCollection.userInterfaceIdiom==UIUserInterfaceIdiomPad &&
        CGRectGetWidth(vc.viewIfLoaded.bounds)>=XEMinDesktopWidth) {
        objc_setAssociatedObject(vc,&XERetryKey,@YES,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        __weak UIViewController *weakVC=vc;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW,(int64_t)(0.25*NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            UIViewController *strongVC=weakVC;
            if (!strongVC) return;
            objc_setAssociatedObject(strongVC,&XERetryKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            XERailState *state=objc_getAssociatedObject(strongVC,&XERailKey);
            if (!state.applied && strongVC.viewIfLoaded.window) XENativeRail(strongVC);
        });
    }
}
static void XEScheduleRailRefresh(XERailState *s) {
    if (!s.applied || s.nativeTabsOnly || s.busy || s.refreshQueued) return;
    s.refreshQueued=YES;
    __weak XERailState *weakState=s;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW,(int64_t)(0.05*NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        XERailState *state=weakState;
        if (!state) return;
        state.refreshQueued=NO;
        if (!state.applied || state.nativeTabsOnly || state.busy) return;
        UIView *common=state.common;
        if ([XEPrefs() boolForKey:XELayoutKey] && common.window && XEDashActive(state.owner)) {
            state.dashSuspended=YES;
            BOOL overlay=XEDashOverlay(state);
            XEMaskRailForDash(state,!overlay);
            if (overlay) XEEnforceRailFrames(state);
            return;
        }
        XEDashRestoreOverlay(state);
        state.dashSuspended=NO;
        XEMaskRailForDash(state,NO);
        if (![XEPrefs() boolForKey:XELayoutKey] || !common.window ||
            state.bar.superview!=common || state.content.superview!=common ||
            !CGAffineTransformIsIdentity(state.bar.transform) ||
            !CGAffineTransformIsIdentity(state.content.transform) ||
            !XEFrameNear(common.bounds,CGRectMake(state.appliedBar.origin.x,state.appliedBar.origin.y,
                state.appliedBar.size.width+state.appliedContent.size.width,state.appliedBar.size.height))) {
            XERestoreRail(state);
            if (state.owner) XENativeRail(state.owner);
            return;
        }
        state.busy=YES;
        XEFrame(state.bar,state.appliedBar);
        BOOL ok=XEReflowTabs(state);
        if (ok) {
            XEApplyCenterFrame(state);
            XEUpdateAvatar(state);
            XEUpdateRight(state);
            XEBringSettings(state);
            state.refreshFailures=0;
            XEStatus([@"左レール再適用: " stringByAppendingString:XEReflowReason]);
        } else {
            state.refreshFailures++;
            XEStatus([NSString stringWithFormat:@"再配置待機 %lu: %@",
                (unsigned long)state.refreshFailures,XEReflowReason]);
        }
        state.busy=NO;
        if (!ok) {
            BOOL retain=XECanRetainRail(state) && XEAttachedRailTabs(state);
            if (retain) XEEnforceRailFrames(state);
            if (state.refreshFailures<3) XEScheduleRailRefresh(state);
            else if (!retain) {
                NSString *reason=XEReflowReason;
                XERestoreRail(state);
                XEStatus([@"再配置失敗、標準UI復元: " stringByAppendingString:reason]);
            } else {
                // 次のネイティブレイアウトを待つ。下部バーを点滅させたり、
                // 有効なキャッシュ済みレールに対してタイマーを回したりしない。
                state.refreshFailures=0;
                XEStatus(@"stable rail: cached geometry retained");
            }
        }
    });
}
// スマートフォン専用のローカルジオメトリ。元の全コントロールとそのアクションを保持する。
@interface XEPhoneNavRecord : NSObject
@property(nonatomic,copy) NSArray<UIView *> *tabs;
@property(nonatomic,copy) NSArray<NSValue *> *originalFrames;
@property(nonatomic,copy) NSArray<NSValue *> *appliedFrames;
@property(nonatomic,strong) NSMapTable<UIView *,NSArray<NSNumber *> *> *masked;
@property(nonatomic,copy) NSArray *order;
@property(nonatomic,copy) NSArray *hidden;
@property(nonatomic) CGRect parentBounds;
@end
@implementation XEPhoneNavRecord
@end
static char XEPhoneNavKey;
static void XEPhoneNavRestore(UIViewController *vc) {
    XEPhoneNavRecord *record=objc_getAssociatedObject(vc,&XEPhoneNavKey);
    if (!record) return;
    for (NSUInteger i=0;i<record.tabs.count;i++) {
        UIView *tab=record.tabs[i];
        XERestoreFrame(tab,record.appliedFrames[i].CGRectValue,record.originalFrames[i].CGRectValue);
        NSArray<NSNumber *> *old=[record.masked objectForKey:tab];
        if (old) {
            if (tab.alpha<0.01) tab.alpha=old[0].doubleValue;
            if (tab.accessibilityElementsHidden) tab.accessibilityElementsHidden=old[1].boolValue;
            objc_setAssociatedObject(tab,&XENavMaskKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        }
    }
    objc_setAssociatedObject(vc,&XEPhoneNavKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}
static void XEPhoneNavApply(UIViewController *vc) {
    UIView *bar=vc.viewIfLoaded;
    UIWindow *window=bar.window;
    if (vc.traitCollection.userInterfaceIdiom!=UIUserInterfaceIdiomPhone || !window || bar.hidden || bar.alpha<0.01) { XEPhoneNavRestore(vc); return; }
    NSArray *order=[XEPrefs() arrayForKey:XENavOrderKey];
    BOOL custom=XENavArrayValid(order,YES) && order.count>0;
    if (!custom) order=@[];
    NSArray *hidden=XENavHidden();
    if (!custom && !hidden.count) { XEPhoneNavRestore(vc); XEPhoneNavStatus=@"標準"; return; }
    XEPhoneNavRecord *prior=objc_getAssociatedObject(vc,&XEPhoneNavKey);
    NSArray<UIView *> *current=XETabs(vc);
    if (prior && [prior.order isEqual:order] && [prior.hidden isEqual:hidden] && current.count==prior.tabs.count && [[NSSet setWithArray:prior.tabs] isEqualToSet:[NSSet setWithArray:current]] && XEFrameNear(prior.parentBounds,prior.tabs.firstObject.superview.bounds)) {
        BOOL stable=YES;
        for (NSUInteger i=0;i<prior.tabs.count;i++) {
            UIView *tab=prior.tabs[i];
            if (!XEFrameNear(tab.frame,prior.appliedFrames[i].CGRectValue) || ([prior.masked objectForKey:tab] && tab.alpha>0.01)) { stable=NO; break; }
        }
        if (stable) return;
    }
    XEPhoneNavRestore(vc);
    NSArray<UIView *> *tabs=[XETabs(vc) sortedArrayUsingComparator:^NSComparisonResult(UIView *a, UIView *b) {
        CGFloat x=CGRectGetMidX(a.frame), y=CGRectGetMidX(b.frame);
        return x<y?NSOrderedAscending:(x>y?NSOrderedDescending:NSOrderedSame);
    }];
    UIView *parent=tabs.firstObject.superview;
    if (!tabs.count) { XEPhoneNavStatus=@"対応する下部タブを未検出"; return; }
    BOOL canReflow=tabs.count>=2 && parent && ![parent isKindOfClass:UIStackView.class];
    CGFloat left=CGRectGetMinX(tabs.firstObject.frame), right=CGRectGetMaxX(tabs.lastObject.frame);
    CGFloat middle=CGRectGetMidY(tabs.firstObject.frame), end=left;
    NSMutableDictionary<NSString *,NSMutableArray<UIView *> *> *groups=[NSMutableDictionary dictionary];
    for (UIView *tab in tabs) {
        CGRect f=tab.frame, inWindow=[parent convertRect:f toView:window];
        if (tab.superview!=parent || !CGAffineTransformIsIdentity(tab.transform) ||
            tab.hidden || tab.alpha<0.01 || f.size.width<24 || f.size.height<24 ||
            fabs(CGRectGetMidY(f)-middle)>8 || CGRectGetMinX(f)<end-2 ||
            CGRectGetMidY(inWindow)<window.bounds.size.height*0.65 ||
            CGRectGetMinX(f)<CGRectGetMinX(parent.bounds)-2 || CGRectGetMaxX(f)>CGRectGetMaxX(parent.bounds)+2)
            canReflow=NO;
        end=CGRectGetMaxX(f);
        NSString *key=XENavKindForBranch(tab);
        if (key) { if (!groups[key]) groups[key]=[NSMutableArray array]; [groups[key] addObject:tab]; }
    }
    NSMutableArray<UIView *> *sorted=[NSMutableArray array], *visible=[NSMutableArray array];
    NSMutableSet<UIView *> *omit=[NSMutableSet set];
    for (NSString *key in XENavOrder()) if (groups[key].count==1 && ![hidden containsObject:key]) [sorted addObject:groups[key].firstObject];
    NSUInteger next=0;
    for (UIView *tab in tabs) {
        NSString *key=XENavKindForBranch(tab);
        BOOL recognized=key && groups[key].count==1;
        if (key && [hidden containsObject:key]) { [omit addObject:tab]; continue; }
        [visible addObject:custom && recognized && next<sorted.count ? sorted[next++] : tab];
    }
    if (!visible.count) { XEPhoneNavStatus=@"標準表示（タブ数不足）"; return; }
    if ([visible isEqualToArray:tabs] && !omit.count) { XEPhoneNavStatus=@"対象タブに変更なし"; return; }
    CGFloat span=right-left, step=span/visible.count;
    // ネイティブバーが配置を所有していても、タブが非表示になることがある。
    for (UIView *tab in visible) if (tab.frame.size.width>step+1) canReflow=NO;
    if (!canReflow && !omit.count) { XEPhoneNavStatus=@"標準配置"; return; }
    XEPhoneNavRecord *record=[XEPhoneNavRecord new];
    record.tabs=tabs; record.order=order; record.hidden=hidden; record.parentBounds=parent.bounds;
    record.masked=[NSMapTable weakToStrongObjectsMapTable];
    NSMutableArray<NSValue *> *original=[NSMutableArray array], *applied=[NSMutableArray array];
    for (UIView *tab in tabs) {
        CGRect old=tab.frame, dest=old;
        [original addObject:[NSValue valueWithCGRect:old]];
        if ([omit containsObject:tab]) {
            [record.masked setObject:@[@(tab.alpha),@(tab.accessibilityElementsHidden)] forKey:tab];
            objc_setAssociatedObject(tab,&XENavMaskKey,@YES,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            tab.alpha=0; tab.accessibilityElementsHidden=YES;
        } else if (canReflow) {
            NSUInteger slot=[visible indexOfObjectIdenticalTo:tab];
            dest.origin.x=left+step*(slot+0.5)-old.size.width*0.5;
            XEFrame(tab,dest);
        }
        [applied addObject:[NSValue valueWithCGRect:dest]];
    }
    record.originalFrames=original; record.appliedFrames=applied;
    objc_setAssociatedObject(vc,&XEPhoneNavKey,record,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    XEPhoneNavStatus=[NSString stringWithFormat:@"%lu件表示 / %lu件非表示 / %@",
        (unsigned long)visible.count,(unsigned long)omit.count,canReflow?@"再配置":@"純正位置"];
}
static void XEPhoneNavTick(void) {
    Class cls=NSClassFromString(@"T1TabBarViewController");
    if (!cls) return;
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (![scene isKindOfClass:UIWindowScene.class] || scene.activationState!=UISceneActivationStateForegroundActive) continue;
        for (UIWindow *window in ((UIWindowScene *)scene).windows) {
            if (!window.isKeyWindow || window.hidden || window.traitCollection.userInterfaceIdiom!=UIUserInterfaceIdiomPhone) continue;
            UIViewController *root=window.rootViewController;
            UIViewController *tab=[root isKindOfClass:cls]?root:XEFindTabChild(root,cls,0);
            if (tab) XEPhoneNavApply(tab);
        }
    }
}
static void XETabLayout(UIViewController *vc,SEL cmd) {
    if (vc.traitCollection.userInterfaceIdiom==UIUserInterfaceIdiomPhone) {
        XEPhoneNavRestore(vc);
        XEOrigTabLayout(vc,cmd);
        XEPhoneNavApply(vc);
        return;
    }
    XEOrigTabLayout(vc,cmd);
    XERailState *s=objc_getAssociatedObject(vc,&XETabRailKey);
    XEEnforceRailFrames(s);
    XEScheduleRailRefresh(s);
}
// ネイティブ Dash メソッドは対象の ObjC メタデータで確認済み。再適用は
// 本来のレイアウトと最終遷移の後に行い、メニューアクションは決して置き換えない。
static void (*XEOrigDashLayout)(UIViewController *,SEL);
static void (*XEOrigDashSettled)(UIViewController *,SEL,BOOL);
static void XEDashLayout(UIViewController *vc,SEL cmd) {
    XERailState *state=objc_getAssociatedObject(vc,&XERailKey);
    XEOrigDashLayout(vc,cmd);
    if (state.applied && state.nativeTabsOnly) {
        state.dashSuspended=XEDashActive(vc);
        if (state.rightGuide) XELayoutRight(state);
        return;
    }
    if (state.applied && !state.dashOverlayBusy) {
        BOOL active=XEDashActive(vc);
        state.dashSuspended=active;
        BOOL overlay=active && XEDashOverlay(state);
        if (!active) XEDashRestoreOverlay(state);
        XEMaskRailForDash(state,active && !overlay);
        XEEnforceRailFrames(state);
    }
}
static void XEDashSettled(UIViewController *vc,SEL cmd,BOOL open) {
    XEOrigDashSettled(vc,cmd,open);
    __weak UIViewController *weak=vc;
    dispatch_async(dispatch_get_main_queue(),^{
        UIViewController *owner=weak;
        if (owner.viewIfLoaded.window) XENativeRail(owner);
    });
    if (!open) {
        // ネイティブなアニメーション完了の後に、別のレイアウトパスが続くことがある。
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW,(int64_t)(0.2*NSEC_PER_SEC)),dispatch_get_main_queue(),^{
            UIViewController *owner=weak;
            if (owner.viewIfLoaded.window && !XEDashActive(owner)) XENativeRail(owner);
        });
    }
}
// 中央または右 Guide でのタップから、切り離し済みネイティブ遷移先へルーティングする。
static __weak XERailState *XERouteState;
static __weak UINavigationController *XERoutePrimary;
static __weak UITouch *XERouteTouch;
static __weak UIWindow *XERouteWindow;
static __weak id XERouteTabReceiver;
static NSUInteger XERouteTabIndex;
static CGPoint XERouteStart;
static NSTimeInterval XERouteDeadline;
static BOOL XERouteBusy, XERouteFromCenter;
static void (*XEOrigRouteEvent)(UIApplication *,SEL,UIEvent *);
static void (*XEOrigRoutePush)(UINavigationController *,SEL,UIViewController *,BOOL);
static void (*XEOrigRouteStack)(UINavigationController *,SEL,NSArray<UIViewController *> *,BOOL);
static void (*XEOrigRouteStackPlain)(UINavigationController *,SEL,NSArray<UIViewController *> *);
static void XERouteClear(void) {
    XERouteState=nil; XERoutePrimary=nil; XERouteTouch=nil; XERouteWindow=nil;
    XERouteTabReceiver=nil; XERouteDeadline=0; XERouteFromCenter=NO;
}
static BOOL XERouteTabMethods(id receiver) {
    if (!receiver) return NO;
    Method get=class_getInstanceMethod(object_getClass(receiver),NSSelectorFromString(@"selectedTabIndex"));
    Method set=class_getInstanceMethod(object_getClass(receiver),NSSelectorFromString(@"selectTabAtIndex:"));
    char ret[8]={0}, out[8]={0}, arg[8]={0};
    if (!get || !set || method_getNumberOfArguments(get)!=2 || method_getNumberOfArguments(set)!=3) return NO;
    method_getReturnType(get,ret,sizeof(ret)); method_getReturnType(set,out,sizeof(out));
    method_getArgumentType(set,2,arg,sizeof(arg));
    return (ret[0]=='q'||ret[0]=='Q') && out[0]=='v' && (arg[0]=='q'||arg[0]=='Q');
}
static NSUInteger XERouteSelectedIndex(id receiver) {
    SEL sel=NSSelectorFromString(@"selectedTabIndex");
    return ((NSUInteger (*)(id,SEL))[receiver methodForSelector:sel])(receiver,sel);
}
static id XERouteFindTabReceiver(XERailState *state) {
    // グローバルなアプリルーターではなく、実際のタブコントローラだけを対象にする。
    id receiver=state.tabController;
    return XERouteTabMethods(receiver) ? receiver:nil;
}
static BOOL XERouteCenterNavMounted(XERailState *state, UINavigationController *nav, UIWindow *window) {
    UIView *view=nav.viewIfLoaded;
    UIView *center=state.content;
    return window && center.window==window && view.window==window &&
        (view==center || [view isDescendantOfView:center]);
}
static UINavigationController *XERouteCenterNav(XERailState *state, UITouch *touch) {
    UINavigationController *native=XEPrimaryNav(state);
    if (XERouteCenterNavMounted(state,native,touch.window) &&
        [touch.view isDescendantOfView:native.viewIfLoaded]) return native;
    for (UIResponder *responder=touch.view;responder;responder=responder.nextResponder) {
        if (![responder isKindOfClass:UIViewController.class]) continue;
        UIViewController *controller=(UIViewController *)responder;
        UINavigationController *nav=[controller isKindOfClass:UINavigationController.class] ?
            (UINavigationController *)controller : controller.navigationController;
        if (XERouteCenterNavMounted(state,nav,touch.window)) return nav;
    }
    return XERouteCenterNavMounted(state,native,touch.window)?native:nil;
}
static XERailState *XERouteTouchState(UITouch *touch, BOOL *fromCenter) {
    *fromCenter=NO;
    BOOL insidePost=NO;
    for (UIView *view=touch.view;view;view=view.superview) {
        XEWeakRail *panelBox=objc_getAssociatedObject(view,&XERightPanelKey);
        XERailState *panelState=panelBox.state;
        if (panelState) {
            if (!panelState.rightDetailOnly && panelState.rightReady && !panelState.dashSuspended && !panelState.rightDragging &&
                XERightVisible(panelState,panelState.rightHost) && ![XEPrefs() boolForKey:XECollapseKey] && !panelState.rightPanel.hidden &&
                [touch.view isDescendantOfView:panelState.rightGuide.viewIfLoaded]) return panelState;
            return nil;
        }
        if (!insidePost && XEIsPostView(view)) insidePost=YES;
        XEWeakRail *centerBox=objc_getAssociatedObject(view,&XEPrimaryColumnKey);
        XERailState *state=centerBox.state;
        if (state) {
            BOOL available=[XEPrefs() boolForKey:XESplitEnabledKey] && state.applied && !state.dashSuspended && !state.rightDragging &&
                !XERightIsCollapsed(state) &&
                CGRectGetWidth(state.appliedContent)>=XEMinCenterWidth+XEMinRightWidth;
            if (available && (insidePost || [touch.view isDescendantOfView:state.content])) {
                *fromCenter=YES;
                return state;
            }
            return nil;
        }
    }
    return nil;
}
static void XERouteEvent(UIApplication *app, SEL cmd, UIEvent *event) {
    if (event.type==UIEventTypeTouches && NSThread.isMainThread) {
        NSSet<UITouch *> *touches=event.allTouches;
        if (touches.count!=1) XERouteClear();
        else for (UITouch *touch in touches) {
            if (touch.phase==UITouchPhaseBegan) {
                XERouteClear();
                BOOL fromCenter=NO;
                XERailState *state=XERouteTouchState(touch,&fromCenter);
                UINavigationController *primary=state?(fromCenter?XERouteCenterNav(state,touch):XEPrimaryNav(state)):nil;
                if (primary && primary!=state.rightGuide && touch.window) {
                    XERouteState=state; XERoutePrimary=primary; XERouteTouch=touch; XERouteWindow=touch.window;
                    XERouteStart=[touch locationInView:touch.window]; XERouteFromCenter=fromCenter;
                    id receiver=fromCenter?nil:XERouteFindTabReceiver(state);
                    XERouteTabReceiver=receiver; XERouteTabIndex=receiver?XERouteSelectedIndex(receiver):NSNotFound;
                }
            } else if (touch==XERouteTouch && XERouteState) {
                CGPoint at=[touch locationInView:touch.window];
                if (touch.phase==UITouchPhaseCancelled || hypot(at.x-XERouteStart.x,at.y-XERouteStart.y)>14 ||
                    touch.window!=XERouteWindow) {
                    XERouteClear();
                }
                else if (touch.phase==UITouchPhaseEnded) {
                    XERouteTouch=nil;
                    BOOL fromCenter=NO;
                    if (XERouteTouchState(touch,&fromCenter)==XERouteState && fromCenter==XERouteFromCenter) {
                        XERouteDeadline=NSProcessInfo.processInfo.systemUptime+(fromCenter?2.5:0.60);
                    } else {
                        XERouteClear();
                    }
                }
            }
        }
    }
    XEOrigRouteEvent(app,cmd,event);
}
static BOOL XENativeGuideDestination(UIViewController *vc) {
    // ナビゲーションコントローラ（NewsNavigationController を含む）、
    // 取り付け済みルート、広範／汎用なタイムラインコントローラを別のスタックへ push しない。
    if (!vc || [vc isKindOfClass:UINavigationController.class]) return NO;
    NSArray<NSString *> *names=@[
        @"TTSSearchContainerViewController", @"TTSSearchContainerViewControllerV2",
        @"TTSSearchResultsViewController",
        @"T1TwitterSwift.TrendingPageViewController", @"_TtC14T1TwitterSwift26TrendingPageViewController",
        @"T1LiveEventViewController", @"T1ArticleViewController",
        @"T1TwitterSwift.ArticleViewController", @"XArticles.ArticleReaderViewController",
        @"_TtC9XArticles27ArticleReaderViewController"
    ];
    for (Class cls=vc.class;cls;cls=class_getSuperclass(cls)) {
        if ([names containsObject:NSStringFromClass(cls)]) return YES;
    }
    return NO;
}
static BOOL XEHasFocalPostView(UIView *root) {
    if (!root) return NO;
    NSMutableArray<UIView *> *queue=[NSMutableArray arrayWithObject:root];
    for (NSUInteger i=0;i<queue.count && i<700;i++) {
        UIView *view=queue[i];
        if (view.hidden || view.alpha<0.01) continue;
        if (XEInstanceOfNamedClass(view,@"T1TweetDetailsFocalStatusView") ||
            XEInstanceOfNamedClass(view,@"T1ConversationFocalStatusView")) return YES;
        if (queue.count<700) [queue addObjectsFromArray:view.subviews];
    }
    return NO;
}
static BOOL XEIsConversationController(UIViewController *controller) {
    if (!controller || [controller isKindOfClass:UINavigationController.class]) return NO;
    Class type=NSClassFromString(@"T1ConversationContainerViewController");
    if (type && [controller isKindOfClass:type]) return YES;
    // XLinks is a distinct native detail route (NeoFreeBird SplitTweetView reference).
    Class linkType=NSClassFromString(@"T1XLinkViewController");
    if (linkType && [controller isKindOfClass:linkType]) return YES;
    // Exact native post-detail class names, including Swift runtime spelling.
    for (Class cls=controller.class;cls;cls=class_getSuperclass(cls)) {
        NSString *name=NSStringFromClass(cls);
        if ([name isEqualToString:@"T1TwitterSwift.ConversationContainerViewController"] ||
            [name isEqualToString:@"_TtC14T1TwitterSwift35ConversationContainerViewController"] ||
            [name isEqualToString:@"T1URTConversationTimelineViewController"] ||
            [name isEqualToString:@"URTConversationTimelineViewController"] ||
            [name isEqualToString:@"T1TwitterSwift.URTConversationTimelineViewController"]) return YES;
    }
    // Some routes install a wrapper instead of the usual conversation VC.
    // Require a focal status view and a post-detail navigation title.
    NSString *title=controller.navigationItem.title ?: controller.title ?: @"";
    if ([@[@"ポスト",@"Post",@"Tweet",@"ツイート"] containsObject:title] &&
        XEHasFocalPostView(controller.viewIfLoaded)) return YES;
    return NO;
}
static BOOL XERouteRightMounted(XERailState *state, UINavigationController *nav, UIWindow *window) {
    UIView *panel=state.rightPanel, *view=nav.viewIfLoaded;
    return state.rightReady && XERightVisible(state,state.rightHost) &&
        window && panel.window==window && !panel.hidden && !view.hidden && view.window==window &&
        [view isDescendantOfView:panel] && !CGRectIsEmpty(view.bounds) &&
        CGRectGetMaxX(state.content.frame)<=CGRectGetMinX(panel.frame)+0.5;
}
// Resolve the mounted center column, including deferred native link-card routes.
// Never route generic browsers, DM, or a controller from another column.
static XERailState *XERouteMountedCenter(UINavigationController *nav) {
    UIView *view=nav.viewIfLoaded;
    UIWindow *window=view.window;
    if (!window || nav.presentedViewController) return nil;
    for (UIView *p=view;p;p=p.superview) {
        XEWeakRail *box=objc_getAssociatedObject(p,&XEPrimaryColumnKey);
        XERailState *state=box.state;
        if (state && state.applied && !XENativeDMSelected(state) &&
            nav!=state.rightGuide && nav!=state.rightAlternate &&
            XERouteCenterNavMounted(state,nav,window)) return state;
    }
    for (XERailState *state in XEPinnedRails.allObjects) {
        if (state.applied && !XENativeDMSelected(state) && nav!=state.rightGuide && nav!=state.rightAlternate &&
            XERouteCenterNavMounted(state,nav,window)) return state;
    }
    return nil;
}
static BOOL XERouteConversation(UINavigationController *target, UIViewController *conversation) {
    if (![XEPrefs() boolForKey:XESplitEnabledKey] || !XEIsConversationController(conversation)) return NO;
    XERailState *s=XERouteState;
    UIWindow *window=XERouteWindow;
    BOOL recent=XERouteFromCenter && XERouteDeadline>0 && NSProcessInfo.processInfo.systemUptime<=XERouteDeadline;
    if (!recent || !XERouteCenterNavMounted(s,target,window)) {
        s=XERouteMountedCenter(target);
        window=target.viewIfLoaded.window;
    }
    if (!s || !XERouteCenterNavMounted(s,target,window)) {
        NSLog(@"[XEnhanced] split rejected: primary not mounted (%@)",NSStringFromClass(target.class));
        return NO;
    }
    UIViewController *host=XEHostForRight(s);
    if (!XEDetachedGuideController(conversation)) return NO;
    if (!host || host.viewIfLoaded.window!=window || !s.applied || s.dashSuspended || XEDashActive(host) ||
        XENativeExtendedPaneVisible(host) || CGRectGetWidth(s.appliedContent)<XEMinCenterWidth+XEMinRightWidth ||
        XERightIsCollapsed(s)) return NO;
    UIViewController *active=s.rightAlternate ?: s.rightGuide;
    UINavigationController *right=s.rightReady && [active isKindOfClass:UINavigationController.class]?(id)active:nil;
    if (right && (right==target || right.transitionCoordinator || right.presentedViewController ||
                  !XERouteRightMounted(s,right,window))) return NO;

    XERouteClear(); XERouteBusy=YES;
    BOOL standalone=!right;
    BOOL shown=NO;
    @try {
        if (standalone) {
            if (s.rightGuide) XERestoreRight(s);
            right=[[UINavigationController alloc] init];
            XEAttachRightController(s,host,right,YES);
        }
        if (XERouteRightMounted(s,right,window)) {
            NSArray<UIViewController *> *previous=right.viewControllers;
            if (XEIsConversationController(right.topViewController)) {
                NSMutableArray<UIViewController *> *stack=[previous mutableCopy];
                [stack replaceObjectAtIndex:stack.count-1 withObject:conversation];
                [right setViewControllers:stack animated:NO];
            } else {
                [right pushViewController:conversation animated:NO];
            }
            shown=right.topViewController==conversation && XERouteRightMounted(s,right,window);
            if (!shown && [right.viewControllers containsObject:conversation])
                [right setViewControllers:previous animated:NO];
        }
        if (!shown && standalone && s.rightGuide==right) XERestoreRight(s);
    } @finally {
        XERouteBusy=NO;
    }
    return shown;
}
static BOOL XERouteNativeGuide(UINavigationController *target, UIViewController *vc) {
    if (!NSThread.isMainThread || XERouteBusy) return NO;
    if (XEIsConversationController(vc)) {
        BOOL routed=XERouteConversation(target,vc);
        NSLog(@"[XEnhanced] split detail %@: %@",NSStringFromClass(vc.class),routed?@"right":@"native fallback");
        return routed;
    }
    if (XERouteFromCenter) return NO;
    XERailState *state=XERouteState;
    UINavigationController *previous=XERoutePrimary;
    if (!state || !previous || XERouteDeadline<=0 ||
        NSProcessInfo.processInfo.systemUptime>XERouteDeadline || !state.rightReady || state.dashSuspended ||
        !XERightVisible(state,state.rightHost) || state.rightPanel.hidden || !XENativeGuideDestination(vc) ||
        vc.parentViewController || vc.presentingViewController || vc.viewIfLoaded.window ||
        ![state.rightGuide isKindOfClass:UINavigationController.class]) return NO;
    UINavigationController *right=(UINavigationController *)state.rightGuide;
    if (target==right) { XERouteClear(); return NO; }
    UIWindow *window=XERouteWindow;
    UINavigationController *current=XEPrimaryNav(state);
    if (!window || state.rightPanel.window!=window || (target!=previous && target!=current) ||
        !right.viewIfLoaded.window || right.transitionCoordinator || right.presentedViewController || !right.viewControllers.count) return NO;
    id receiver=XERouteTabReceiver;
    NSUInteger index=XERouteTabIndex;
    BOOL changed=current!=previous;
    if (changed && (!XERouteTabMethods(receiver) || receiver!=state.tabController || index==NSNotFound || index>=state.tabs.count)) return NO;
    XERouteClear(); XERouteBusy=YES;
    // 新しい画面は右スタックだけに属し、ネイティブな Back を保持する。
    [right pushViewController:vc animated:NO];
    if (changed && XERouteSelectedIndex(receiver)!=index) {
        SEL sel=NSSelectorFromString(@"selectTabAtIndex:");
        ((void (*)(id,SEL,NSUInteger))[receiver methodForSelector:sel])(receiver,sel,index);
    }
    XERouteBusy=NO;
    XELayoutRight(state);
    return YES;
}
static char XERouteRepairKey, XERouteRepairAttemptsKey, XERouteRepairTimeKey;
static UINavigationController *XERouteVisibleDetailNav(XERailState *state) {
    UIWindow *window=state.content.window;
    if (!window || !state.owner || window.rootViewController.presentedViewController || state.owner.presentedViewController) return nil;
    UINavigationController *primary=XEPrimaryNav(state);
    if (primary.viewControllers.count>1 && XEIsConversationController(primary.topViewController) &&
        XERouteMountedCenter(primary)==state && XERouteCenterNavMounted(state,primary,window) &&
        primary.topViewController.viewIfLoaded.window==window) return primary;
    NSMutableArray<UIViewController *> *queue=[NSMutableArray arrayWithObject:state.owner];
    for (NSUInteger i=0;i<queue.count && i<128;i++) {
        UIViewController *vc=queue[i];
        if (vc==state.rightGuide || vc==state.rightAlternate) continue;
        if ([vc isKindOfClass:UINavigationController.class]) {
            UINavigationController *nav=(UINavigationController *)vc;
            UIViewController *top=nav.topViewController;
            UIView *v=top.viewIfLoaded;
            if (nav.viewControllers.count>1 && XEIsConversationController(top) &&
                XERouteMountedCenter(nav)==state && v.window==window && !v.hidden && v.alpha>0.05 &&
                CGRectIntersectsRect([v convertRect:v.bounds toView:state.content],state.content.bounds)) return nav;
            if (top) [queue addObject:top];
        } else [queue addObjectsFromArray:vc.childViewControllers];
    }
    return nil;
}
static void XERouteRepairMountedDetail(XERailState *state) {
    if (!state.applied || XERouteBusy || ![XEPrefs() boolForKey:XESplitEnabledKey] ||
        XERightIsCollapsed(state) || state.dashSuspended || state.rightDragging ||
        XEDashActive(state.owner) || XENativeExtendedPaneVisible(XEHostForRight(state))) return;
    if (XENativeDMSelected(state)) return;
    UINavigationController *nav=XERouteVisibleDetailNav(state);
    if (!nav) {
        UINavigationController *primary=XEPrimaryNav(state);
        UIViewController *top=primary.topViewController;
        NSString *title=top.navigationItem.title ?: top.title ?: @"";
        static char loggedKey;
        if (primary.viewControllers.count>1 && [@[@"ポスト",@"Post",@"Tweet",@"ツイート"] containsObject:title] &&
            !objc_getAssociatedObject(top,&loggedKey)) {
            objc_setAssociatedObject(top,&loggedKey,@YES,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            NSLog(@"[XEnhanced] split unmatched detail class=%@ nav=%@ focal=%d",NSStringFromClass(top.class),NSStringFromClass(primary.class),XEHasFocalPostView(top.viewIfLoaded));
        }
        return;
    }
    NSArray<UIViewController *> *stack=nav.viewControllers;
    UIViewController *detail=stack.lastObject;
    if (stack.count<2 || !XEIsConversationController(detail) || XERouteMountedCenter(nav)!=state ||
        nav.presentedViewController || objc_getAssociatedObject(detail,&XERouteRepairKey)) return;
    if ([objc_getAssociatedObject(detail,&XERouteRepairAttemptsKey) unsignedIntegerValue]>=3) return;
    NSNumber *last=objc_getAssociatedObject(detail,&XERouteRepairTimeKey);
    if (last && NSProcessInfo.processInfo.systemUptime-last.doubleValue<0.75) return;
    if (CGRectGetWidth(state.appliedContent)<XEMinCenterWidth+XEMinRightWidth) return;
    UINavigationController *right=(id)(state.rightAlternate ?: state.rightGuide);
    if (state.rightReady && (![right isKindOfClass:UINavigationController.class] || right.transitionCoordinator ||
        right.presentedViewController || !XERouteRightMounted(state,right,nav.viewIfLoaded.window))) return;
    objc_setAssociatedObject(detail,&XERouteRepairKey,@YES,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    __weak XERailState *weakState=state;
    __weak UINavigationController *weakNav=nav;
    void (^repair)(void)=^{
        XERailState *s=weakState; UINavigationController *n=weakNav;
        if (!s || !n || ![XEPrefs() boolForKey:XESplitEnabledKey] || XERightIsCollapsed(s) ||
            XERouteBusy || n.transitionCoordinator || n.presentedViewController ||
            ![n.viewControllers isEqualToArray:stack] || XERouteMountedCenter(n)!=s ||
            s.dashSuspended || XEDashActive(s.owner)) {
            objc_setAssociatedObject(detail,&XERouteRepairKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC); return;
        }
        NSUInteger attempt=[objc_getAssociatedObject(detail,&XERouteRepairAttemptsKey) unsignedIntegerValue]+1;
        objc_setAssociatedObject(detail,&XERouteRepairAttemptsKey,@(attempt),OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        objc_setAssociatedObject(detail,&XERouteRepairTimeKey,@(NSProcessInfo.processInfo.systemUptime),OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        NSArray *base=[stack subarrayWithRange:NSMakeRange(0,stack.count-1)];
        @try {
            XERouteBusy=YES;
            [n setViewControllers:base animated:NO];
        } @catch (NSException *e) {
            NSLog(@"[XEnhanced] detail detach exception %@",e.name);
        } @finally { XERouteBusy=NO; }
        // UIKit may keep the popped view mounted until its next layout pass.
        // Do not try to push it into a second navigation controller in the same call stack.
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW,(int64_t)(0.12*NSEC_PER_SEC)),dispatch_get_main_queue(),^{
            BOOL moved=NO;
            @try {
                if ([n.viewControllers isEqualToArray:base] && XERouteMountedCenter(n)==s &&
                    [XEPrefs() boolForKey:XESplitEnabledKey] && !XERightIsCollapsed(s) &&
                    !n.transitionCoordinator && !XERouteBusy && XEDetachedGuideController(detail))
                    moved=XERouteConversation(n,detail);
            } @catch (NSException *e) { NSLog(@"[XEnhanced] detail move exception %@",e.name); }
            @finally {
                XERouteBusy=YES;
                @try {
                    if (!moved && [n.viewControllers isEqualToArray:base] &&
                        (!detail.parentViewController || detail.parentViewController==n))
                        [n setViewControllers:stack animated:NO];
                } @finally {
                    XERouteBusy=NO;
                    objc_setAssociatedObject(detail,&XERouteRepairKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                }
            }
            NSLog(@"[XEnhanced] mounted split detail %@ attempt %lu: %@",NSStringFromClass(detail.class),(unsigned long)attempt,moved?@"right":@"native fallback");
        });
    };
    id<UIViewControllerTransitionCoordinator> coordinator=nav.transitionCoordinator;
    if (coordinator) {
        BOOL scheduled=[coordinator animateAlongsideTransition:nil completion:^(id<UIViewControllerTransitionCoordinatorContext> context){
            if (context.isCancelled) { objc_setAssociatedObject(detail,&XERouteRepairKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC); return; }
            dispatch_async(dispatch_get_main_queue(),repair);
        }];
        if (!scheduled) objc_setAssociatedObject(detail,&XERouteRepairKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    } else dispatch_async(dispatch_get_main_queue(),repair);
}
static void XERoutePush(UINavigationController *nav, SEL cmd, UIViewController *vc, BOOL animated) {
    if (!XERouteNativeGuide(nav,vc)) XEOrigRoutePush(nav,cmd,vc,animated);
}
static BOOL XERouteStackCandidate(UINavigationController *nav, NSArray<UIViewController *> *stack) {
    if (!NSThread.isMainThread || XERouteBusy) return NO;
    // 純粋な追加は push と等しい。その他の置換には触らない。
    NSArray *old=nav.viewControllers;
    BOOL append=old.count>0 && stack.count==old.count+1;
    if (append) for (NSUInteger i=0;i<old.count;i++) if (old[i]!=stack[i]) { append=NO; break; }
    BOOL replaceDetail=old.count>1 && old.count==stack.count && XEIsConversationController(old.lastObject) && XEIsConversationController(stack.lastObject) && old.lastObject!=stack.lastObject;
    if (replaceDetail) for (NSUInteger i=0;i+1<old.count;i++) if (old[i]!=stack[i]) { replaceDetail=NO; break; }
    return (append || replaceDetail) && XERouteNativeGuide(nav,stack.lastObject);
}
static void XERouteStack(UINavigationController *nav, SEL cmd, NSArray<UIViewController *> *stack, BOOL animated) {
    if (!XERouteStackCandidate(nav,stack)) XEOrigRouteStack(nav,cmd,stack,animated);
}
static void XERouteStackPlain(UINavigationController *nav, SEL cmd, NSArray<UIViewController *> *stack) {
    if (!XERouteStackCandidate(nav,stack)) XEOrigRouteStackPlain(nav,cmd,stack);
}
// Route before native navigation attaches the detail to the primary stack.
// A separate captured original for each class/selector avoids using the base
// UIKit IMP to call an overridden X navigation method.
static NSMutableSet<NSString *> *XENativeRouteHooks;
static BOOL XENativeRouteSignature(Method method, BOOL animated) {
    if (!method || method_getNumberOfArguments(method)!=(animated?4:3)) return NO;
    char ret[8]={0}, obj[8]={0}, flag[8]={0};
    method_getReturnType(method,ret,sizeof(ret));
    method_getArgumentType(method,2,obj,sizeof(obj));
    if (animated) method_getArgumentType(method,3,flag,sizeof(flag));
    return ret[0]=='v' && obj[0]=='@' && (!animated || flag[0]=='B' || flag[0]=='c');
}
static void XEInstallNativeRouteMethod(Class cls, SEL sel, BOOL push, BOOL animated) {
    if (!cls || ![cls isSubclassOfClass:UINavigationController.class]) return;
    if (!XENativeRouteHooks) XENativeRouteHooks=[NSMutableSet set];
    NSString *key=[NSString stringWithFormat:@"%@/%@",NSStringFromClass(cls),NSStringFromSelector(sel)];
    if ([XENativeRouteHooks containsObject:key]) return;
    Method method=class_getInstanceMethod(cls,sel);
    if (!XENativeRouteSignature(method,animated)) return;
    IMP previous=method_getImplementation(method);
    Method inherited=class_getInstanceMethod(class_getSuperclass(cls),sel);
    // A directly inherited method already uses the superclass routing hook.
    if (inherited && previous==method_getImplementation(inherited)) return;
    IMP replacement=NULL;
    if (push) {
        replacement=imp_implementationWithBlock(^(UINavigationController *nav, UIViewController *vc, BOOL animate){
            if (NSThread.isMainThread && !XERouteBusy && XEIsConversationController(vc) &&
                XERouteNativeGuide(nav,vc)) return;
            ((void (*)(id,SEL,id,BOOL))previous)(nav,sel,vc,animate);
        });
    } else if (animated) {
        replacement=imp_implementationWithBlock(^(UINavigationController *nav, NSArray<UIViewController *> *stack, BOOL animate){
            if (NSThread.isMainThread && !XERouteBusy && XEIsConversationController(stack.lastObject) &&
                XERouteStackCandidate(nav,stack)) return;
            ((void (*)(id,SEL,id,BOOL))previous)(nav,sel,stack,animate);
        });
    } else {
        replacement=imp_implementationWithBlock(^(UINavigationController *nav, NSArray<UIViewController *> *stack){
            if (NSThread.isMainThread && !XERouteBusy && XEIsConversationController(stack.lastObject) &&
                XERouteStackCandidate(nav,stack)) return;
            ((void (*)(id,SEL,id))previous)(nav,sel,stack);
        });
    }
    if (!replacement) return;
    if (!XEReplace(cls,sel,replacement)) { imp_removeBlock(replacement); return; }
    [XENativeRouteHooks addObject:key];
    NSLog(@"[XEnhanced] split navigation installed %@",key);
}
static void XEInstallNativeRouteClasses(void) {
    for (NSString *name in @[@"T1TabNavigationController",@"XNAVNavigationController"]) {
        Class cls=NSClassFromString(name);
        XEInstallNativeRouteMethod(cls,@selector(pushViewController:animated:),YES,YES);
        XEInstallNativeRouteMethod(cls,@selector(setViewControllers:animated:),NO,YES);
        XEInstallNativeRouteMethod(cls,@selector(setViewControllers:),NO,NO);
    }
}
static void XEInstallRightNavigation(void) {
    if (!XEOrigRoutePush) XEOrigRoutePush=(__typeof__(XEOrigRoutePush))XEReplace(UINavigationController.class,@selector(pushViewController:animated:),(IMP)XERoutePush);
    if (!XEOrigRouteStack) XEOrigRouteStack=(__typeof__(XEOrigRouteStack))XEReplace(UINavigationController.class,@selector(setViewControllers:animated:),(IMP)XERouteStack);
    if (!XEOrigRouteStackPlain) XEOrigRouteStackPlain=(__typeof__(XEOrigRouteStackPlain))XEReplace(UINavigationController.class,@selector(setViewControllers:),(IMP)XERouteStackPlain);
    XEInstallNativeRouteClasses();
    if (XEOrigRoutePush && XEOrigRouteStack && !XEOrigRouteEvent) XEOrigRouteEvent=(__typeof__(XEOrigRouteEvent))XEReplace(UIApplication.class,@selector(sendEvent:),(IMP)XERouteEvent);
}
static void XEInstallLayout(void) {
    XEInstallRightNavigation();
    Class split=NSClassFromString(@"T1AppSplitViewController");
    Class tab=NSClassFromString(@"T1TabBarViewController");
    XEInstallRightSizing(split);
    if (!XEOrigSplitLayout && split)
        XEOrigSplitLayout=(void (*)(UIViewController *,SEL))XEReplace(split,@selector(viewDidLayoutSubviews),(IMP)XESplitLayout);
    if (!XEOrigTabLayout && tab && [tab instancesRespondToSelector:@selector(tabViews)])
        XEOrigTabLayout=(void (*)(UIViewController *,SEL))XEReplace(tab,NSSelectorFromString(@"_t1_layoutTabBar"),(IMP)XETabLayout);
    if (split && !XEOrigDashLayout && class_getInstanceMethod(split,NSSelectorFromString(@"private_applyDashLayoutAndNotify")))
        XEOrigDashLayout=(__typeof__(XEOrigDashLayout))XEReplace(split,NSSelectorFromString(@"private_applyDashLayoutAndNotify"),(IMP)XEDashLayout);
    if (split && !XEOrigDashSettled && class_getInstanceMethod(split,NSSelectorFromString(@"private_notifyDashDidSettleOpen:")))
        XEOrigDashSettled=(__typeof__(XEOrigDashSettled))XEReplace(split,NSSelectorFromString(@"private_notifyDashDidSettleOpen:"),(IMP)XEDashSettled);
    if (split && !XEOrigDashGestureUpdate) {
        SEL sel=NSSelectorFromString(@"private_updateDashGestureRecognizersEnabled");
        Method m=class_getInstanceMethod(split,sel);
        char type[8]={0};
        if (m) method_getReturnType(m,type,sizeof(type));
        if (m && method_getNumberOfArguments(m)==2 && type[0]=='v')
            XEOrigDashGestureUpdate=(__typeof__(XEOrigDashGestureUpdate))XEReplace(split,sel,(IMP)XEDashGestureUpdate);
    }
    XESplitInstalled=XEOrigSplitLayout!=NULL;
    XETabInstalled=XEOrigTabLayout!=NULL;
}
static void XEInstallWindowGesture(void) {
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (![scene isKindOfClass:UIWindowScene.class]) continue;
        for (UIWindow *window in ((UIWindowScene *)scene).windows) {
            if (!window.isKeyWindow || !window.rootViewController) continue;
            XEAddSettingsGesture(window.rootViewController);
        }
    }
}

// ユーザーが開始する MP4 保存。既に提供された直接アクセス可能な
// HTTPS 動画 CDN URL だけを使う。認証情報、プライベート API、cookie、DRM 処理はしない。
static BOOL XEVideoURLAllowed(NSURL *url) {
    return [url isKindOfClass:NSURL.class] &&
        [url.scheme.lowercaseString isEqualToString:@"https"] &&
        [url.host.lowercaseString isEqualToString:@"video.twimg.com"] &&
        (!url.port || url.port.integerValue==443) &&
        !url.user.length && !url.password.length &&
        [url.pathExtension.lowercaseString isEqualToString:@"mp4"];
}

static BOOL XEImageURLAllowed(NSURL *url) {
    return [url isKindOfClass:NSURL.class] &&
        [url.scheme.lowercaseString isEqualToString:@"https"] &&
        [url.host.lowercaseString isEqualToString:@"pbs.twimg.com"] &&
        (!url.port || url.port.integerValue==443) && !url.user.length && !url.password.length &&
        [url.path hasPrefix:@"/media/"] && url.path.length>7;
}
static NSURL *XEOriginalImageURL(NSURL *url) {
    // 古いメディアモデルは HTTP 画像 URL を持つことがある。既知の
    // 画像 CDN だけをアップグレードし、リクエスト作成前に HTTPS 結果を検証する。
    if ([url.scheme.lowercaseString isEqualToString:@"http"] &&
        [url.host.lowercaseString isEqualToString:@"pbs.twimg.com"] &&
        !url.port && !url.user && !url.password) {
        NSURLComponents *secure=[NSURLComponents componentsWithURL:url resolvingAgainstBaseURL:NO];
        secure.scheme=@"https";
        url=secure.URL;
    }
    if (!XEImageURLAllowed(url)) return nil;
    NSURLComponents *parts=[NSURLComponents componentsWithURL:url resolvingAgainstBaseURL:NO];
    NSMutableArray<NSURLQueryItem *> *query=[NSMutableArray array];
    for (NSURLQueryItem *item in parts.queryItems)
        if ([item.name isEqualToString:@"format"]) [query addObject:item];
    // 旧式 URL はパスに :large サフィックスを使うことがある。
    NSString *path=parts.path;
    NSRange suffix=[path rangeOfString:@":" options:NSBackwardsSearch];
    if (suffix.location!=NSNotFound) parts.path=[path substringToIndex:suffix.location];
    [query addObject:[NSURLQueryItem queryItemWithName:@"name" value:@"orig"]];
    parts.queryItems=query; parts.fragment=nil;
    return XEImageURLAllowed(parts.URL) ? parts.URL : nil;
}
@interface XEVideoSessionDelegate : NSObject <NSURLSessionTaskDelegate>
@property(nonatomic) BOOL image;
@end
@implementation XEVideoSessionDelegate
- (void)URLSession:(NSURLSession *)session task:(NSURLSessionTask *)task
 willPerformHTTPRedirection:(NSHTTPURLResponse *)response
         newRequest:(NSURLRequest *)request
  completionHandler:(void (^)(NSURLRequest * _Nullable))completionHandler {
    // 信頼できる同じ HTTPS CDN の直接 MP4 だけ。他の遷移先には従わない。
    completionHandler((self.image ? XEImageURLAllowed(request.URL) : XEVideoURLAllowed(request.URL)) ? request : nil);
}
@end

static UIViewController *XEVideoPresenter(UIWindow *window) {
    UIViewController *top=window.rootViewController;
    if (!top || window.windowScene.activationState!=UISceneActivationStateForegroundActive) return nil;
    for (NSUInteger i=0; i<32 && top.presentedViewController; ++i) {
        top=top.presentedViewController;
        if (top.isBeingDismissed || top.isBeingPresented) return nil;
    }
    if (top.viewIfLoaded.window!=window || top.presentedViewController ||
        [top isKindOfClass:UIAlertController.class]) return nil;
    return top;
}
static void XEVideoMessage(UIWindow *window, NSString *message) {
    UIViewController *top=XEVideoPresenter(window);
    if (!top) return;
    UIAlertController *alert=[UIAlertController alertControllerWithTitle:@"メディアの保存"
        message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"閉じる" style:UIAlertActionStyleCancel handler:nil]];
    [top presentViewController:alert animated:YES completion:nil];
}
static void XEVideoAnchor(UIViewController *sheet, UIViewController *presenter) {
    UIPopoverPresentationController *popover=sheet.popoverPresentationController;
    if (!popover) return;
    popover.sourceView=presenter.view;
    CGRect b=presenter.view.bounds;
    popover.sourceRect=CGRectMake(CGRectGetMidX(b),CGRectGetMidY(b),1,1);
    popover.permittedArrowDirections=0;
}
static void XEShareMediaFiles(UIWindow *window, NSArray<NSURL *> *files, NSURL *directory, NSUInteger attempt) {
    UIViewController *top=XEVideoPresenter(window);
    if (!top) {
        if (window && attempt<25) {
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW,200*NSEC_PER_MSEC),dispatch_get_main_queue(), ^{
                XEShareMediaFiles(window,files,directory,attempt+1);
            });
            return;
        }
        [NSFileManager.defaultManager removeItemAtURL:directory error:nil];
        return;
    }
    UIActivityViewController *activity=[[UIActivityViewController alloc]
        initWithActivityItems:files applicationActivities:nil];
    XEVideoAnchor(activity,top);
    activity.completionWithItemsHandler=^(UIActivityType type, BOOL completed,
                                             NSArray *items, NSError *error) {
        [NSFileManager.defaultManager removeItemAtURL:directory error:nil];
        if (error) dispatch_async(dispatch_get_main_queue(), ^{
            XEVideoMessage(window,@"保存できませんでした。");
        });
    };
    [top presentViewController:activity animated:YES completion:nil];
}
static void XEPhotoTrySave(NSArray<NSURL *> *files, void (^completion)(BOOL)) {
    id usage=NSBundle.mainBundle.infoDictionary[@"NSPhotoLibraryAddUsageDescription"];
    if (![XEPrefs() boolForKey:XEPhotoDirectKey]) { completion(NO); return; }
    if (![usage isKindOfClass:NSString.class] || ![usage length]) { completion(NO); return; }
    if (!files.count) { completion(NO); return; }
    for (NSURL *file in files) if (![@[@"mp4",@"jpg",@"jpeg",@"png",@"gif",@"heic"] containsObject:file.pathExtension.lowercaseString]) { completion(NO); return; }
    [PHPhotoLibrary requestAuthorizationForAccessLevel:PHAccessLevelAddOnly handler:^(PHAuthorizationStatus status){
        if (status!=PHAuthorizationStatusAuthorized && status!=PHAuthorizationStatusLimited) { dispatch_async(dispatch_get_main_queue(),^{ completion(NO); }); return; }
        [[PHPhotoLibrary sharedPhotoLibrary] performChanges:^{
            for (NSURL *file in files) {
                BOOL video=[file.pathExtension.lowercaseString isEqualToString:@"mp4"];
                PHAssetCreationRequest *request=[PHAssetCreationRequest creationRequestForAsset];
                [request addResourceWithType:video?PHAssetResourceTypeVideo:PHAssetResourceTypePhoto fileURL:file options:nil];
            }
        } completionHandler:^(BOOL success,NSError *error){ dispatch_async(dispatch_get_main_queue(),^{ completion(success); }); }];
    }];
}
static void XEVideoShareFile(UIWindow *window, NSURL *file, NSURL *directory) {
    XEPhotoTrySave(@[file],^(BOOL success){
        if (!success) { XEShareMediaFiles(window,@[file],directory,0); return; }
        [NSFileManager.defaultManager removeItemAtURL:directory error:nil]; XEVideoMessage(window,@"写真アプリに保存しました。");
    });
}
static BOOL XEVideoLooksLikeMP4(NSURL *file) {
    NSFileHandle *handle=[NSFileHandle fileHandleForReadingFromURL:file error:nil];
    if (!handle) return NO;
    NSData *header=[handle readDataOfLength:12];
    [handle closeFile];
    if (header.length<12) return NO;
    const unsigned char *b=header.bytes;
    return b[4]=='f' && b[5]=='t' && b[6]=='y' && b[7]=='p';
}
static NSString *XEImageExtension(NSURL *file) {
    NSFileHandle *handle=[NSFileHandle fileHandleForReadingFromURL:file error:nil];
    if (!handle) return nil;
    NSData *header=[handle readDataOfLength:12]; [handle closeFile];
    const unsigned char *b=header.bytes;
    if (header.length>=3 && b[0]==0xff && b[1]==0xd8 && b[2]==0xff) return @"jpg";
    if (header.length>=8 && memcmp(b,"\x89PNG\r\n\x1a\n",8)==0) return @"png";
    if (header.length>=6 && (memcmp(b,"GIF87a",6)==0 || memcmp(b,"GIF89a",6)==0)) return @"gif";
    if (header.length>=12 && memcmp(b,"RIFF",4)==0 && memcmp(b+8,"WEBP",4)==0) return @"webp";
    return nil;
}
static void XEMediaDownload(UIWindow *window, NSURL *url, BOOL image) {
    if (!(image ? XEImageURLAllowed(url) : XEVideoURLAllowed(url))) return;
    UIViewController *top=XEVideoPresenter(window);
    if (!top) return;
    NSURLSessionConfiguration *cfg=NSURLSessionConfiguration.ephemeralSessionConfiguration;
    cfg.HTTPShouldSetCookies=NO;
    cfg.HTTPCookieStorage=nil;
    cfg.URLCredentialStorage=nil;
    cfg.URLCache=nil;
    cfg.timeoutIntervalForRequest=45;
    cfg.timeoutIntervalForResource=600;
    XEVideoSessionDelegate *delegate=[XEVideoSessionDelegate new]; delegate.image=image;
    NSURLSession *session=[NSURLSession sessionWithConfiguration:cfg delegate:delegate delegateQueue:nil];
    UIAlertController *progress=[UIAlertController alertControllerWithTitle:(image ? @"画像をダウンロード中" : @"動画をダウンロード中")
        message:@"完了すると保存先を選択できます。" preferredStyle:UIAlertControllerStyleAlert];
    __weak UIAlertController *weakProgress=progress;
    __block BOOL cancelled=NO;
    NSURLSessionDownloadTask *task=[session downloadTaskWithURL:url
        completionHandler:^(NSURL *location, NSURLResponse *response, NSError *error) {
        NSURL *directory=nil, *file=nil;
        NSString *failure=nil;
        NSHTTPURLResponse *http=[response isKindOfClass:NSHTTPURLResponse.class] ? (id)response : nil;
        NSString *extension=location ? (image ? XEImageExtension(location) : (XEVideoLooksLikeMP4(location) ? @"mp4" : nil)) : nil;
        if (error || !location || !http || http.statusCode!=200 ||
            !(image ? XEImageURLAllowed(response.URL) : XEVideoURLAllowed(response.URL)) || !extension) {
            if (error) failure=[NSString stringWithFormat:@"通信エラー: %@",error.localizedDescription];
            else if (http && http.statusCode!=200) failure=[NSString stringWithFormat:@"取得に失敗しました (HTTP %ld)。",(long)http.statusCode];
            else failure=image ? @"対応する画像形式ではありません。" : @"取得したファイルが対応するMP4ではありません。";
        } else {
            directory=[[NSURL fileURLWithPath:NSTemporaryDirectory() isDirectory:YES]
                URLByAppendingPathComponent:[@"XEnhanced-" stringByAppendingString:NSUUID.UUID.UUIDString] isDirectory:YES];
            NSError *fsError=nil;
            if ([NSFileManager.defaultManager createDirectoryAtURL:directory
                withIntermediateDirectories:YES attributes:nil error:&fsError]) {
                file=[directory URLByAppendingPathComponent:[NSString stringWithFormat:@"X-%@.%@",image?@"image":@"video",extension]];
                if (![NSFileManager.defaultManager moveItemAtURL:location toURL:file error:&fsError]) file=nil;
            }
            if (!file) failure=@"一時ファイルを作成できませんでした。";
        }
        [session finishTasksAndInvalidate];
        dispatch_async(dispatch_get_main_queue(), ^{
            void (^finish)(void)=^{
                if (cancelled || !file) {
                    if (directory) [NSFileManager.defaultManager removeItemAtURL:directory error:nil];
                    if (!cancelled) XEVideoMessage(window,failure ?: @"メディアを保存できませんでした。");
                } else {
                    XEVideoShareFile(window,file,directory);
                }
            };
            UIAlertController *shown=weakProgress;
            if (shown.presentingViewController && !shown.isBeingDismissed)
                [shown dismissViewControllerAnimated:YES completion:finish];
            else finish();
        });
    }];
    [progress addAction:[UIAlertAction actionWithTitle:@"キャンセル" style:UIAlertActionStyleCancel
        handler:^(UIAlertAction *action) {
            cancelled=YES;
            [task cancel];
            [session invalidateAndCancel];
        }]];
    [top presentViewController:progress animated:YES completion:^{ [task resume]; }];
}
static CGSize XEVideoDimensions(NSURL *url) {
    NSRegularExpression *regex=[NSRegularExpression regularExpressionWithPattern:@"([0-9]{2,5})x([0-9]{2,5})" options:0 error:nil];
    NSString *path=url.path ?: @"";
    NSTextCheckingResult *match=[regex firstMatchInString:path options:0 range:NSMakeRange(0,path.length)];
    if (!match) return CGSizeZero;
    return CGSizeMake([[path substringWithRange:[match rangeAtIndex:1]] integerValue],
                      [[path substringWithRange:[match rangeAtIndex:2]] integerValue]);
}
static NSURL *XEVideoURL(id value) {
    if ([value isKindOfClass:NSURL.class]) return value;
    if ([value isKindOfClass:NSString.class]) return [NSURL URLWithString:value];
    return nil;
}
static NSURL *XEVideoSelect(NSArray<NSURL *> *candidates, NSInteger quality) {
    NSURL *best=nil, *lowest=nil, *unknown=nil;
    double high=-1, low=DBL_MAX;
    for (NSURL *url in candidates) {
        CGSize d=XEVideoDimensions(url);
        double pixels=d.width*d.height;
        if (pixels<=0) { if (!unknown) unknown=url; continue; }
        if (pixels<low) { lowest=url; low=pixels; }
        if (quality>=0 && (quality==0 || MIN(d.width,d.height)<=quality) && pixels>high) {
            best=url; high=pixels;
        }
    }
    return quality<0 ? (lowest ?: unknown) : (best ?: lowest ?: unknown);
}
static NSArray *XEPostMediaEntities(id status) {
    NSArray *best=@[];
    for (NSString *key in @[@"entities",@"extendedEntities"]) {
        id candidate=XEGet(XEGet(status,key),@"media");
        if ([candidate isKindOfClass:NSArray.class] && [candidate count]>best.count) best=candidate;
    }
    id direct=XEGet(status,@"mediaEntities");
    if ([direct isKindOfClass:NSArray.class] && [direct count]>best.count) best=direct;
    return best;
}
static NSArray<NSURL *> *XEVideoURLs(id status, BOOL highest) {
    id media=XEPostMediaEntities(status);
    if (![media isKindOfClass:NSArray.class]) return @[];
    NSMutableArray<NSURL *> *urls=[NSMutableArray array];
    NSInteger quality=highest?0:[XEPrefs() integerForKey:XEVideoQualityKey];
    for (id entity in (NSArray *)media) {
        id info=XEGet(entity,@"videoInfo");
        id variants=XEGet(info,@"variants");
        NSMutableArray<NSURL *> *candidates=[NSMutableArray array];
        if ([variants isKindOfClass:NSArray.class]) {
            for (id variant in (NSArray *)variants) {
                id type=XEGet(variant,@"contentType");
                if ([type isKindOfClass:NSString.class] && [type length] &&
                    ![((NSString *)type).lowercaseString hasPrefix:@"video/mp4"]) continue;
                NSURL *url=XEVideoURL(XEGet(variant,@"url"));
                if (XEVideoURLAllowed(url) && ![candidates containsObject:url]) [candidates addObject:url];
            }
        }
        NSURL *primary=XEVideoURL(XEGet(info,@"primaryUrl"));
        if (XEVideoURLAllowed(primary) && ![candidates containsObject:primary]) [candidates addObject:primary];
        NSURL *best=XEVideoSelect(candidates,quality);
        if (best && ![urls containsObject:best]) [urls addObject:best];
    }
    return urls.copy;
}
static UIWindow *XEVideoWindow(UIViewController *source) {
    UIWindow *window=source.viewIfLoaded.window;
    if (window) return window;
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (![scene isKindOfClass:UIWindowScene.class] || scene.activationState!=UISceneActivationStateForegroundActive) continue;
        for (UIWindow *candidate in ((UIWindowScene *)scene).windows)
            if (candidate.isKeyWindow && candidate.rootViewController) return candidate;
    }
    return nil;
}
static void XEMediaShowChoices(UIWindow *window, NSArray<NSURL *> *urls, NSUInteger attempts, BOOL image) {
    if (!window) return;
    UIViewController *top=XEVideoPresenter(window);
    if (!top || top.isBeingPresented || top.isBeingDismissed) {
        if (attempts<30) dispatch_after(dispatch_time(DISPATCH_TIME_NOW,(int64_t)(0.2*NSEC_PER_SEC)),
            dispatch_get_main_queue(),^{ XEMediaShowChoices(window,urls,attempts+1,image); });
        else NSLog(@"[XEnhanced] Video presenter unavailable");
        return;
    }
    if (!urls.count) { XEVideoMessage(window,image ? @"保存可能な画像がありません。" : @"保存可能なMP4が見つかりませんでした。HLSのみの動画には未対応です。"); return; }
    if (urls.count==1) { XEMediaDownload(window,urls.firstObject,image); return; }
    UIAlertController *sheet=[UIAlertController alertControllerWithTitle:(image ? @"保存する画像" : @"保存する動画")
        message:nil preferredStyle:UIAlertControllerStyleActionSheet];
    [urls enumerateObjectsUsingBlock:^(NSURL *url, NSUInteger idx, BOOL *stop) {
        [sheet addAction:[UIAlertAction actionWithTitle:[NSString stringWithFormat:@"%@ %lu",image?@"画像":@"動画",(unsigned long)(idx+1)]
            style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW,(int64_t)(0.4*NSEC_PER_SEC)),dispatch_get_main_queue(), ^{
                    XEMediaShowChoices(window,@[url],0,image);
                });
            }]];
    }];
    [sheet addAction:[UIAlertAction actionWithTitle:@"キャンセル" style:UIAlertActionStyleCancel handler:nil]];
    XEVideoAnchor(sheet,top);
    [top presentViewController:sheet animated:YES completion:nil];
}
// 選択したものを上限付きで直列にダウンロードする。単体保存と同じ CDN とファイル検証を使う。
@interface XEMediaBatch : NSObject
@property(nonatomic,weak) UIWindow *window;
@property(nonatomic,weak) UIAlertController *progress;
@property(nonatomic,strong) NSURL *directory;
@property(nonatomic,copy) NSArray<NSDictionary *> *entries;
@property(nonatomic,strong) NSMutableArray<NSURL *> *files;
@property(nonatomic,strong) NSURLSession *session;
@property(nonatomic) NSUInteger index;
@property(nonatomic) BOOL cancelled;
- (void)next;
- (void)finish:(NSString *)failure;
@end
@implementation XEMediaBatch
- (void)finish:(NSString *)failure {
    [self.session invalidateAndCancel]; self.session=nil;
    UIWindow *window=self.window;
    NSURL *directory=self.directory;
    NSArray *files=self.files.copy;
    BOOL cancelled=self.cancelled;
    void (^complete)(void)=^{
        if (cancelled || failure || !window || !files.count) {
            [NSFileManager.defaultManager removeItemAtURL:directory error:nil];
            if (!cancelled && failure) XEVideoMessage(window,failure);
            return;
        }
        XEPhotoTrySave(files,^(BOOL success){
            if (success) { [NSFileManager.defaultManager removeItemAtURL:directory error:nil]; XEVideoMessage(window,@"写真アプリに一括保存しました。"); return; }
            XEShareMediaFiles(window,files,directory,0);
        });
    };
    UIAlertController *shown=self.progress;
    if (shown.presentingViewController && !shown.isBeingDismissed) [shown dismissViewControllerAnimated:YES completion:complete];
    else complete();
}
- (void)next {
    if (self.cancelled) { [self finish:nil]; return; }
    if (self.index>=self.entries.count) { [self finish:nil]; return; }
    NSDictionary *entry=self.entries[self.index]; NSURL *url=entry[@"url"]; BOOL image=[entry[@"image"] boolValue];
    if (!(image ? XEImageURLAllowed(url) : XEVideoURLAllowed(url))) { [self finish:@"対応していないメディアです。"]; return; }
    self.progress.message=[NSString stringWithFormat:@"%lu / %lu",(unsigned long)(self.index+1),(unsigned long)self.entries.count];
    NSURLSessionConfiguration *cfg=NSURLSessionConfiguration.ephemeralSessionConfiguration;
    cfg.HTTPShouldSetCookies=NO; cfg.HTTPCookieStorage=nil; cfg.URLCredentialStorage=nil; cfg.URLCache=nil;
    cfg.timeoutIntervalForRequest=45; cfg.timeoutIntervalForResource=600;
    XEVideoSessionDelegate *delegate=[XEVideoSessionDelegate new]; delegate.image=image;
    NSURLSession *session=[NSURLSession sessionWithConfiguration:cfg delegate:delegate delegateQueue:nil]; self.session=session;
    NSUInteger index=self.index; NSURL *directory=self.directory;
    NSURLSessionDownloadTask *task=[session downloadTaskWithURL:url completionHandler:^(NSURL *location, NSURLResponse *response, NSError *error){
        NSHTTPURLResponse *http=[response isKindOfClass:NSHTTPURLResponse.class] ? (id)response:nil;
        NSString *ext=location ? (image ? XEImageExtension(location) : (XEVideoLooksLikeMP4(location)?@"mp4":nil)):nil;
        NSURL *file=nil;
        if (!error && http.statusCode==200 && ext && (image ? XEImageURLAllowed(response.URL):XEVideoURLAllowed(response.URL))) {
            file=[directory URLByAppendingPathComponent:[NSString stringWithFormat:@"X-%lu.%@",(unsigned long)(index+1),ext]];
            if (![NSFileManager.defaultManager moveItemAtURL:location toURL:file error:nil]) file=nil;
        }
        [session finishTasksAndInvalidate];
        dispatch_async(dispatch_get_main_queue(),^{
            self.session=nil;
            if (self.cancelled) { [self finish:nil]; return; }
            if (!file) { [self finish:[NSString stringWithFormat:@"%lu件目の取得に失敗しました。一括保存を中止しました。",(unsigned long)(index+1)]]; return; }
            [self.files addObject:file]; self.index++; [self next];
        });
    }];
    [task resume];
}
@end
static void XEMediaBatchStart(UIWindow *window, NSArray *entries, NSUInteger attempts) {
    if (!window || entries.count<2 || entries.count>XEMediaLimit) return;
    UIViewController *top=XEVideoPresenter(window);
    if (!top || top.isBeingPresented || top.isBeingDismissed) {
        if (attempts<25) dispatch_after(dispatch_time(DISPATCH_TIME_NOW,(int64_t)(0.2*NSEC_PER_SEC)),dispatch_get_main_queue(),^{ XEMediaBatchStart(window,entries,attempts+1); });
        return;
    }
    XEMediaBatch *batch=[XEMediaBatch new]; batch.window=window; batch.entries=entries; batch.files=[NSMutableArray new];
    batch.directory=[[NSURL fileURLWithPath:NSTemporaryDirectory() isDirectory:YES] URLByAppendingPathComponent:[@"XEnhanced-Batch-" stringByAppendingString:NSUUID.UUID.UUIDString] isDirectory:YES];
    if (![NSFileManager.defaultManager createDirectoryAtURL:batch.directory withIntermediateDirectories:YES attributes:nil error:nil]) { XEVideoMessage(window,@"一時フォルダを作成できませんでした。"); return; }
    UIAlertController *progress=[UIAlertController alertControllerWithTitle:@"メディアを一括取得中" message:@"準備中" preferredStyle:UIAlertControllerStyleAlert];
    batch.progress=progress;
    [progress addAction:[UIAlertAction actionWithTitle:@"キャンセル" style:UIAlertActionStyleCancel handler:^(UIAlertAction *a){ batch.cancelled=YES; [batch.session invalidateAndCancel]; }]];
    [top presentViewController:progress animated:YES completion:^{ [batch next]; }];
}
static NSString *XEPostText(id status) {
    for (NSString *key in @[@"fullText",@"text",@"displayText"]) {
        id value=XEGet(status,key);
        if ([value isKindOfClass:NSAttributedString.class]) value=[value string];
        if (![value isKindOfClass:NSString.class] || ![value length]) continue;
        NSString *text=value;
        return text;
    }
    return nil;
}

static NSString *XEStatusAuthorName(id status) {
    NSString *name=XEString(XEGet(status,@"fromUserName"));
    if (name.length) return name;
    id author=XEGet(status,@"user") ?: XEGet(status,@"author");
    name=XEString(XEGet(author,@"username"));
    return name.length ? name : XEString(XEGet(author,@"screenName"));
}

static NSString *XEProfileURL(id name) {
    if (![name isKindOfClass:NSString.class] || ![name length] || [name length]>15) return nil;
    NSCharacterSet *allowed=[NSCharacterSet characterSetWithCharactersInString:@"abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_"];
    if ([name rangeOfCharacterFromSet:allowed.invertedSet].location!=NSNotFound) return nil;
    return [@"https://x.com/" stringByAppendingString:name];
}

static NSURL *XEWebPostURL(id value) {
    NSURL *url=XEVideoURL(value);
    if (![url.scheme.lowercaseString isEqualToString:@"https"] || url.user || url.password || url.port) return nil;
    NSString *host=url.host.lowercaseString;
    NSString *destination=[XEPrefs() stringForKey:XEDestinationKey];
    BOOL official=[@[@"x.com",@"twitter.com",@"www.x.com",@"www.twitter.com",@"mobile.x.com",@"mobile.twitter.com"]
        containsObject:host ?: @""];
    BOOL converted=destination.length && ![destination isEqualToString:@"original"] &&
        [XEDestinations() containsObject:destination] && [destination isEqualToString:host];
    if (!official && !converted) return nil;
    NSString *path=url.path;
    if (!path.length || [path rangeOfString:@"^/(?:[A-Za-z0-9_]{1,15}/status|i/web/status)/[0-9]+/?$"
                                    options:NSRegularExpressionSearch].location==NSNotFound) return nil;
    return [NSURL URLWithString:[@"https://x.com" stringByAppendingString:path]];
}

static NSURL *XEStatusPermalink(id status) {
    if (!XEInstanceOfNamedClass(status,@"TFNTwitterStatus")) return nil;
    SEL selector=NSSelectorFromString(@"statusID");
    Method method=class_getInstanceMethod(object_getClass(status),selector);
    if (!method || method_getNumberOfArguments(method)!=2) return nil;
    char type[16]={0};
    method_getReturnType(method,type,sizeof(type));
    if (strcmp(type,@encode(NSInteger))!=0) return nil;
    NSInteger number=((NSInteger (*)(id,SEL))method_getImplementation(method))(status,selector);
    if (number<=0) return nil;
    return [NSURL URLWithString:[NSString stringWithFormat:@"https://x.com/i/web/status/%ld",(long)number]];
}

static void XEOpenWebPost(UIWindow *window, NSURL *url, NSUInteger attempt) {
    if (!window || window.windowScene.activationState!=UISceneActivationStateForegroundActive) return;
    UIViewController *top=XEVideoPresenter(window);
    if (top && ![top isKindOfClass:SFSafariViewController.class]) {
        XEPresentWebPage(top,url);
    } else if (!top && attempt<25) {
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW,200*NSEC_PER_MSEC),dispatch_get_main_queue(), ^{
            XEOpenWebPost(window,url,attempt+1);
        });
    }
}
static NSURL *XECardCDNURL(id value) {
    NSURL *url=XEVideoURL(value);
    if ([url.scheme.lowercaseString isEqualToString:@"http"]) {
        NSURLComponents *c=[NSURLComponents componentsWithURL:url resolvingAgainstBaseURL:NO]; c.scheme=@"https"; url=c.URL;
    }
    if (![url.scheme.lowercaseString isEqualToString:@"https"] || ![url.host.lowercaseString isEqualToString:@"pbs.twimg.com"] || url.user.length || url.password.length || (url.port && url.port.integerValue!=443)) return nil;
    for (NSString *prefix in @[@"/media/",@"/profile_images/",@"/ext_tw_video_thumb/",@"/amplify_video_thumb/",@"/tweet_video_thumb/"]) if ([url.path hasPrefix:prefix]) return url;
    return nil;
}
@interface XECardSessionDelegate : NSObject <NSURLSessionTaskDelegate>
@end
@implementation XECardSessionDelegate
- (void)URLSession:(NSURLSession *)session task:(NSURLSessionTask *)task willPerformHTTPRedirection:(NSHTTPURLResponse *)response newRequest:(NSURLRequest *)request completionHandler:(void (^)(NSURLRequest *))completionHandler {
    completionHandler(XECardCDNURL(request.URL)?request:nil);
}
@end
static NSURL *XECardFirstURL(id object, NSArray<NSString *> *keys) {
    for (NSString *key in keys) { NSURL *url=XECardCDNURL(XEGet(object,key)); if (url) return url; } return nil;
}
static NSDictionary *XECardData(id status, NSString *text, NSString *handle) {
    id user=XEGet(status,@"user") ?: XEGet(status,@"author");
    NSString *name=nil;
    for (NSString *key in @[@"fullName",@"name",@"displayName"]) { name=XEString(XEGet(user,key)); if (name.length) break; }
    if (!name.length) name=XEString(XEGet(status,@"fromUserFullName"));
    NSURL *avatar=XECardFirstURL(user,@[@"profileImageURL",@"profileImageUrl",@"profileImageURLHTTPS",@"profileImageUrlHttps"]);
    if (!avatar) avatar=XECardFirstURL(status,@[@"profileImageURL",@"fromUserProfileImageURL"]);
    NSMutableArray *media=[NSMutableArray array];
    id entities=XEPostMediaEntities(status);
    if ([entities isKindOfClass:NSArray.class]) for (id entity in entities) {
        BOOL video=XEGet(entity,@"videoInfo")!=nil;
        NSURL *url=XECardFirstURL(entity,video?@[@"thumbnailURL",@"previewImageURL",@"mediaURL",@"mediaURLHTTPS",@"mediaUrl"]:@[@"mediaURL",@"mediaURLHTTPS",@"mediaUrl",@"thumbnailURL",@"previewImageURL"]);
        if (url && !video) url=XEOriginalImageURL(url) ?: url;
        if (media.count<XEMediaLimit) [media addObject:@{ @"url":url ?: NSNull.null,@"video":@(video)}];
    }
    return @{@"text":text ?: @"",@"name":name.length?name:(handle ?: @""),@"handle":handle ?: @"",@"avatar":avatar ?: NSNull.null,@"media":media.copy};
}
static void XECardRender(UIWindow *window, NSDictionary *data, UIImage *avatar, NSArray *media, NSUInteger attempts) {
    UIViewController *top=XEVideoPresenter(window);
    if (!top || top.presentedViewController || top.isBeingDismissed) { if (attempts<20) dispatch_after(dispatch_time(DISPATCH_TIME_NOW,150*NSEC_PER_MSEC),dispatch_get_main_queue(),^{XECardRender(window,data,avatar,media,attempts+1);}); return; }
    BOOL dark=window.traitCollection.userInterfaceStyle==UIUserInterfaceStyleDark;
    UIColor *fg=dark?UIColor.whiteColor:UIColor.blackColor, *bg=dark?UIColor.blackColor:UIColor.whiteColor;
    UIColor *muted=dark?[UIColor colorWithWhite:.65 alpha:1]:[UIColor colorWithWhite:.38 alpha:1];
    CGFloat width=640,pad=24,bodyWidth=592;
    NSString *text=data[@"text"], *name=data[@"name"], *handle=data[@"handle"];
    NSDictionary *attrs=@{NSFontAttributeName:[UIFont systemFontOfSize:25],NSForegroundColorAttributeName:fg};
    NSStringDrawingOptions opts=NSStringDrawingUsesLineFragmentOrigin|NSStringDrawingUsesFontLeading;
    CGFloat body=ceil([text boundingRectWithSize:CGSizeMake(bodyWidth,CGFLOAT_MAX) options:opts attributes:attrs context:nil].size.height);
    CGFloat y=100+body+(body>0?16:0), height=y+pad;
    NSMutableArray *heights=[NSMutableArray array];
    for (id item in media) { UIImage *im=[item isKindOfClass:UIImage.class]?item:nil; CGFloat h=im.size.width>0?bodyWidth*im.size.height/im.size.width:100; h=MAX(1,h); [heights addObject:@(h)]; height+=h+12; }
    CGFloat outputScale=MIN(1.0,16000.0/MAX(1.0,height));
    if (!isfinite(height) || height<=0 || outputScale<0.05) { XEVideoMessage(window,@"画像が長すぎるため生成できませんでした。"); return; }
    UIGraphicsImageRendererFormat *format=[UIGraphicsImageRendererFormat defaultFormat]; format.scale=1; format.opaque=YES;
    UIImage *image=[[[UIGraphicsImageRenderer alloc] initWithSize:CGSizeMake(ceil(width*outputScale),ceil(height*outputScale)) format:format] imageWithActions:^(UIGraphicsImageRendererContext *ctx){
        CGContextScaleCTM(ctx.CGContext,outputScale,outputScale);
        [bg setFill]; [ctx fillRect:CGRectMake(0,0,width,height)];
        CGRect ar=CGRectMake(pad,24,48,48); CGContextSaveGState(ctx.CGContext); [[UIBezierPath bezierPathWithOvalInRect:ar] addClip]; [muted setFill]; [ctx fillRect:ar]; if (avatar) [avatar drawInRect:ar]; CGContextRestoreGState(ctx.CGContext);
        NSMutableParagraphStyle *trunc=[NSMutableParagraphStyle new]; trunc.lineBreakMode=NSLineBreakByTruncatingTail;
        NSString *heading=handle.length?[NSString stringWithFormat:@"%@ (@%@)",name,[handle hasPrefix:@"@"]?[handle substringFromIndex:1]:handle]:name;
        [heading drawInRect:CGRectMake(84,38,380,34) withAttributes:@{NSFontAttributeName:[UIFont boldSystemFontOfSize:23],NSForegroundColorAttributeName:fg,NSParagraphStyleAttributeName:trunc}];
        NSDictionary *brand=@{NSFontAttributeName:[UIFont systemFontOfSize:17 weight:UIFontWeightMedium],NSForegroundColorAttributeName:muted};
        CGFloat bw=[@"XEnhanced" sizeWithAttributes:brand].width; [@"XEnhanced" drawAtPoint:CGPointMake(width-pad-bw,24) withAttributes:brand];
        [text drawWithRect:CGRectMake(pad,100,bodyWidth,body+2) options:opts attributes:attrs context:nil];
        CGFloat pos=y; for (NSUInteger i=0;i<media.count;i++) { CGFloat h=[heights[i] doubleValue]; CGRect r=CGRectMake(pad,pos,bodyWidth,h); id item=media[i]; if ([item isKindOfClass:UIImage.class]) [item drawInRect:r]; else { [muted setStroke]; [[UIBezierPath bezierPathWithRect:r] stroke]; [@"メディアを取得できませんでした" drawAtPoint:CGPointMake(pad+12,pos+30) withAttributes:brand]; } pos+=h+12; }
    }];
    NSData *png=UIImagePNGRepresentation(image); if (!png) return;
    NSURL *file=[[NSURL fileURLWithPath:NSTemporaryDirectory() isDirectory:YES] URLByAppendingPathComponent:[NSString stringWithFormat:@"XEnhanced-%@.png",NSUUID.UUID.UUIDString]];
    if (![png writeToURL:file atomically:YES]) return;
    UIActivityViewController *share=[[UIActivityViewController alloc] initWithActivityItems:@[file] applicationActivities:nil]; share.completionWithItemsHandler=^(UIActivityType type,BOOL completed,NSArray *items,NSError *error){ [NSFileManager.defaultManager removeItemAtURL:file error:nil]; }; XEVideoAnchor(share,top); [top presentViewController:share animated:YES completion:nil];
}
static void XEPostImage(UIWindow *window, NSDictionary *data) {
    NSURLSessionConfiguration *config=NSURLSessionConfiguration.ephemeralSessionConfiguration; config.HTTPShouldSetCookies=NO; config.HTTPCookieStorage=nil; config.URLCredentialStorage=nil; config.timeoutIntervalForRequest=15; config.timeoutIntervalForResource=25;
    NSURLSession *session=[NSURLSession sessionWithConfiguration:config delegate:[XECardSessionDelegate new] delegateQueue:nil];
    NSMutableArray *urls=[NSMutableArray arrayWithObject:data[@"avatar"]]; for (NSDictionary *entry in data[@"media"]) [urls addObject:entry[@"url"]];
    NSMutableArray *results=[NSMutableArray array]; for (id ignored in urls) [results addObject:NSNull.null];
    dispatch_group_t group=dispatch_group_create();
    for (NSUInteger i=0;i<urls.count;i++) { NSURL *url=XECardCDNURL(urls[i]); if (!url) continue; dispatch_group_enter(group); [[session dataTaskWithURL:url completionHandler:^(NSData *bytes,NSURLResponse *response,NSError *error){
        UIImage *im=nil; if (!error && [(NSHTTPURLResponse *)response statusCode]==200 && XECardCDNURL(response.URL) && bytes.length<=24*1024*1024) im=[UIImage imageWithData:bytes];
        @synchronized(results) { if (im) results[i]=im; } dispatch_group_leave(group);
    }] resume]; }
    dispatch_group_notify(group,dispatch_get_main_queue(),^{ [session finishTasksAndInvalidate]; UIImage *avatar=[results[0] isKindOfClass:UIImage.class]?results[0]:nil; XECardRender(window,data,avatar,[results subarrayWithRange:NSMakeRange(1,results.count-1)],0); });
}
// ユーザーが明示的に選択した再生。Save と同じ直接 MP4 URL だけを使う。
// ホストプレイヤーを変更せず、認証情報、cookie、ヘッダーを持ち越さない。
static BOOL XEHasAudioBackgroundMode(void) {
    id modes=NSBundle.mainBundle.infoDictionary[@"UIBackgroundModes"];
    return [modes isKindOfClass:NSArray.class] && [modes containsObject:@"audio"];
}
static char XEDedicatedRateKey;
static void (*XEOriginalPlayerPlay)(AVPlayer *,SEL);
static void (*XEOriginalPlayerPlayAtRate)(AVPlayer *,SEL,float);
static void (*XEOriginalPlayerSetRate)(AVPlayer *,SEL,float);
static BOOL XEApplyingPlayerRate;

@interface XENativeRateRecord : NSObject
@property(nonatomic,weak) AVPlayerItem *item;
@property(nonatomic) float appliedRate;
@end
@implementation XENativeRateRecord
@end
static NSMapTable<AVPlayer *,XENativeRateRecord *> *XENativeRatePlayers;

static BOOL XEPostVideoItem(AVPlayerItem *item) {
    AVAsset *asset=item.asset;
    if (![asset isKindOfClass:AVURLAsset.class]) return NO;
    NSURL *url=((AVURLAsset *)asset).URL;
    if (XEVideoURLAllowed(url)) return YES;
    if (![url.scheme.lowercaseString isEqualToString:@"https"] ||
        ![url.host.lowercaseString isEqualToString:@"video.twimg.com"] ||
        (url.port && url.port.integerValue!=443) || url.user || url.password ||
        ![url.pathExtension.lowercaseString isEqualToString:@"m3u8"]) return NO;
    NSString *path=url.path;
    return [path hasPrefix:@"/ext_tw_video/"] || [path hasPrefix:@"/amplify_video/"];
}

static float XEAdjustPlayerRate(AVPlayer *player, float requested) {
    if (!NSThread.isMainThread || XEApplyingPlayerRate || requested<=0) return requested;
    NSNumber *dedicated=objc_getAssociatedObject(player,&XEDedicatedRateKey);
    if (dedicated) return requested==1 ? dedicated.floatValue : requested;
    if (UIApplication.sharedApplication.applicationState!=UIApplicationStateActive) return requested;

    AVPlayerItem *item=player.currentItem;
    if (!XEPostVideoItem(item)) {
        [XENativeRatePlayers removeObjectForKey:player];
        return requested;
    }
    if (requested!=1) {
        XENativeRateRecord *record=[XENativeRatePlayers objectForKey:player];
        if (record.item!=item || fabsf(record.appliedRate-requested)>0.01f)
            [XENativeRatePlayers removeObjectForKey:player];
        return requested;
    }
    if (!XENativeRatePlayers) XENativeRatePlayers=[NSMapTable weakToStrongObjectsMapTable];
    XENativeRateRecord *record=[XENativeRatePlayers objectForKey:player];
    if (!record || record.item!=item) {
        record=[XENativeRateRecord new];
        record.item=item;
        [XENativeRatePlayers setObject:record forKey:player];
    }
    float rate=[XEPrefs() boolForKey:XENativeVideoRateKey]?XEPreferredPlayerRate():1;
    record.appliedRate=rate;
    return rate;
}

static void XEPlayerPlay(AVPlayer *player, SEL cmd) {
    float rate=XEAdjustPlayerRate(player,1);
    if (rate!=1 && XEOriginalPlayerPlayAtRate) {
        XEApplyingPlayerRate=YES;
        XEOriginalPlayerPlayAtRate(player,@selector(playImmediatelyAtRate:),rate);
        XEApplyingPlayerRate=NO;
    } else {
        XEOriginalPlayerPlay(player,cmd);
    }
}
static void XEPlayerPlayAtRate(AVPlayer *player, SEL cmd, float rate) {
    float adjusted=XEAdjustPlayerRate(player,rate);
    if (adjusted==rate) {
        XEOriginalPlayerPlayAtRate(player,cmd,rate);
        return;
    }
    XEApplyingPlayerRate=YES;
    XEOriginalPlayerPlayAtRate(player,cmd,adjusted);
    XEApplyingPlayerRate=NO;
}
static void XEPlayerSetRate(AVPlayer *player, SEL cmd, float rate) {
    XEOriginalPlayerSetRate(player,cmd,XEAdjustPlayerRate(player,rate));
}

static void XEInstallPlaybackRate(void) {
    if (!XEOriginalPlayerPlayAtRate)
        XEOriginalPlayerPlayAtRate=(__typeof__(XEOriginalPlayerPlayAtRate))XEReplace(AVPlayer.class,@selector(playImmediatelyAtRate:),(IMP)XEPlayerPlayAtRate);
    if (!XEOriginalPlayerPlay)
        XEOriginalPlayerPlay=(__typeof__(XEOriginalPlayerPlay))XEReplace(AVPlayer.class,@selector(play),(IMP)XEPlayerPlay);
    if (!XEOriginalPlayerSetRate)
        XEOriginalPlayerSetRate=(__typeof__(XEOriginalPlayerSetRate))XEReplace(AVPlayer.class,@selector(setRate:),(IMP)XEPlayerSetRate);
}

static void XERefreshRunningVideoRates(void) {
    if (!XEOriginalPlayerSetRate) return;
    float rate=[XEPrefs() boolForKey:XENativeVideoRateKey]?XEPreferredPlayerRate():1;
    for (AVPlayer *player in XENativeRatePlayers.keyEnumerator.allObjects) {
        XENativeRateRecord *record=[XENativeRatePlayers objectForKey:player];
        AVPlayerItem *item=player.currentItem;
        if (item!=record.item || !XEPostVideoItem(item)) {
            [XENativeRatePlayers removeObjectForKey:player];
            continue;
        }
        if (player.timeControlStatus==AVPlayerTimeControlStatusPaused || player.rate<=0 ||
            fabsf(player.rate-record.appliedRate)>0.01f || fabsf(rate-record.appliedRate)<0.01f) continue;
        record.appliedRate=rate;
        XEOriginalPlayerSetRate(player,@selector(setRate:),rate);
    }
}

@interface XEPlayerSurface : UIView
@property(nonatomic,readonly) AVPlayerLayer *playerLayer;
@end
@implementation XEPlayerSurface
+ (Class)layerClass { return AVPlayerLayer.class; }
- (AVPlayerLayer *)playerLayer { return (AVPlayerLayer *)self.layer; }
@end

@interface XEPlayerPanelPresentation : UIPresentationController
@property(nonatomic,strong) UIView *dimmingView;
@end
@implementation XEPlayerPanelPresentation
- (BOOL)shouldRemovePresentersView { return NO; }
- (BOOL)shouldPresentInFullscreen { return NO; }
- (UIModalPresentationStyle)adaptivePresentationStyleForTraitCollection:(UITraitCollection *)traits {
    return UIModalPresentationNone;
}
- (CGRect)frameOfPresentedViewInContainerView {
    UIView *container=self.containerView;
    if (!container) return CGRectZero;
    CGRect safe=UIEdgeInsetsInsetRect(container.bounds,container.safeAreaInsets);
    CGFloat width=MIN(760,CGRectGetWidth(safe)*0.97);
    CGFloat height=MIN(600,CGRectGetHeight(safe)*0.94);
    return CGRectIntegral(CGRectMake(CGRectGetMidX(safe)-width/2,CGRectGetMidY(safe)-height/2,width,height));
}
- (void)presentationTransitionWillBegin {
    UIView *container=self.containerView;
    self.dimmingView=[[UIView alloc] initWithFrame:container.bounds];
    self.dimmingView.autoresizingMask=UIViewAutoresizingFlexibleWidth|UIViewAutoresizingFlexibleHeight;
    self.dimmingView.backgroundColor=[UIColor colorWithWhite:0 alpha:0.46];
    [container insertSubview:self.dimmingView atIndex:0];
    self.presentedView.layer.cornerRadius=16;
    self.presentedView.clipsToBounds=YES;
    self.presentedView.frame=self.frameOfPresentedViewInContainerView;
}
- (void)containerViewWillLayoutSubviews {
    [super containerViewWillLayoutSubviews];
    self.presentedView.frame=self.frameOfPresentedViewInContainerView;
}
- (void)presentationTransitionDidEnd:(BOOL)completed {
    if (!completed) [self.dimmingView removeFromSuperview];
}
- (void)dismissalTransitionDidEnd:(BOOL)completed {
    if (completed) [self.dimmingView removeFromSuperview];
}
@end

static NSMutableDictionary<NSString *,NSNumber *> *XEPlayerPositions;
@interface XEStandardPlayer : UIViewController <AVPictureInPictureControllerDelegate, UIViewControllerTransitioningDelegate>
@property(nonatomic,copy) NSString *resumeKey;
@property(nonatomic,strong) XEPlayerSurface *surface;
@property(nonatomic,strong) UIButton *playButton;
@property(nonatomic,strong) UIButton *pipButton;
@property(nonatomic,strong) UISlider *seekSlider;
@property(nonatomic,strong) AVPictureInPictureController *pipController;
@property(nonatomic,strong) id timeObserver;
@property(nonatomic) BOOL seeking;
@property(nonatomic) NSUInteger seekGeneration;
@property(nonatomic,strong) AVPlayer *ownedPlayer;
@property(nonatomic,copy) NSString *priorCategory;
@property(nonatomic,copy) NSString *priorMode;
@property(nonatomic) AVAudioSessionCategoryOptions priorOptions;
@property(nonatomic) BOOL changedAudio;
@property(nonatomic) BOOL pipActive;
@property(nonatomic) BOOL closed;
@property(nonatomic,strong) id failureObserver;
@property(nonatomic) float playbackSpeed;
- (BOOL)prepareAudio;
- (void)finish;
- (void)updateSpeedMenu;
- (void)configurePictureInPicture;
@end
@implementation XEStandardPlayer
- (BOOL)prepareAudio {
    AVAudioSession *audio=AVAudioSession.sharedInstance;
    self.priorCategory=audio.category; self.priorMode=audio.mode; self.priorOptions=audio.categoryOptions;
    // 録音や通話セッションを変更しない。
    if (![audio.category isEqual:AVAudioSessionCategoryPlayback] && ![audio.category isEqual:AVAudioSessionCategoryAmbient] && ![audio.category isEqual:AVAudioSessionCategorySoloAmbient]) return NO;
    NSError *error=nil;
    if (![audio.category isEqual:AVAudioSessionCategoryPlayback]) {
        if (![audio setCategory:AVAudioSessionCategoryPlayback mode:AVAudioSessionModeMoviePlayback options:0 error:&error]) return NO;
        self.changedAudio=YES;
    }
    if (![audio setActive:YES error:&error]) {
        if (self.changedAudio) {
            [audio setCategory:self.priorCategory mode:self.priorMode options:self.priorOptions error:nil];
            self.changedAudio=NO;
        }
        return NO;
    }
    return YES;
}
- (void)updateSpeedMenu {
    __weak typeof(self) weakSelf=self;
    NSMutableArray *actions=[NSMutableArray new];
    for (NSNumber *rate in XEPlayerRates()) {
        NSString *title=[NSString stringWithFormat:@"%@×",rate];
        UIAction *action=[UIAction actionWithTitle:title image:nil identifier:nil handler:^(UIAction *selected){
            XEStandardPlayer *screen=weakSelf;
            if (!screen || screen.closed) return;
            BOOL playing=screen.ownedPlayer.timeControlStatus!=AVPlayerTimeControlStatusPaused &&
                screen.ownedPlayer.rate>0;
            screen.playbackSpeed=rate.floatValue;
            objc_setAssociatedObject(screen.ownedPlayer,&XEDedicatedRateKey,rate,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            if (@available(iOS 16.0,*)) screen.ownedPlayer.defaultRate=screen.playbackSpeed;
            if (playing) screen.ownedPlayer.rate=screen.playbackSpeed;
            [screen updateSpeedMenu];
        }];
        action.state=rate.floatValue==self.playbackSpeed ? UIMenuElementStateOn : UIMenuElementStateOff;
        [actions addObject:action];
    }
    UIMenu *menu=[UIMenu menuWithTitle:@"再生速度" children:actions];
    UIBarButtonItem *button=[[UIBarButtonItem alloc] initWithTitle:[NSString stringWithFormat:@"%g×",self.playbackSpeed]
        style:UIBarButtonItemStylePlain target:nil action:nil];
    button.menu=menu;
    button.accessibilityLabel=[NSString stringWithFormat:@"再生速度 %g 倍",self.playbackSpeed];
    self.navigationItem.rightBarButtonItem=button;
}
- (void)refreshTransport:(CMTime)time {
    if (self.closed) return;
    AVPlayer *player=self.ownedPlayer;
    BOOL playing=player.timeControlStatus!=AVPlayerTimeControlStatusPaused;
    NSString *title=playing?@"一時停止":@"再生";
    [self.playButton setImage:[UIImage systemImageNamed:playing?@"pause.fill":@"play.fill"] forState:UIControlStateNormal];
    self.playButton.accessibilityLabel=title;
    double duration=CMTimeGetSeconds(player.currentItem.duration);
    BOOL seekable=isfinite(duration) && duration>0;
    self.seekSlider.enabled=seekable;
    if (seekable && !self.seekSlider.isTracking && !self.seeking) {
        double position=CMTimeGetSeconds(time);
        if (isfinite(position)) self.seekSlider.value=MIN(1,MAX(0,position/duration));
    }
}
- (void)togglePlayback {
    if (self.closed) return;
    AVPlayer *player=self.ownedPlayer;
    if (player.timeControlStatus!=AVPlayerTimeControlStatusPaused) {
        [player pause];
    } else {
        double duration=CMTimeGetSeconds(player.currentItem.duration);
        double position=CMTimeGetSeconds(player.currentTime);
        if (isfinite(duration) && isfinite(position) && duration>0 && position>=duration-0.1)
            [player seekToTime:kCMTimeZero];
        [player playImmediatelyAtRate:self.playbackSpeed];
    }
    [self refreshTransport:player.currentTime];
}
- (void)seekChanged:(UISlider *)slider {
    if (!slider.isTracking) [self seekToSlider:slider];
}
- (void)seekToSlider:(UISlider *)slider {
    AVPlayer *player=self.ownedPlayer;
    double duration=CMTimeGetSeconds(player.currentItem.duration);
    if (self.closed || !isfinite(duration) || duration<=0) return;
    self.seeking=YES;
    NSUInteger generation=++self.seekGeneration;
    __weak typeof(self) weakSelf=self;
    [player seekToTime:CMTimeMakeWithSeconds(duration*slider.value,600) completionHandler:^(BOOL finished) {
        dispatch_async(dispatch_get_main_queue(), ^{
            XEStandardPlayer *screen=weakSelf;
            if (screen && !screen.closed && generation==screen.seekGeneration) {
                screen.seeking=NO;
                [screen refreshTransport:screen.ownedPlayer.currentTime];
            }
        });
    }];
}
- (void)seekCancelled:(UISlider *)slider {
    [self refreshTransport:self.ownedPlayer.currentTime];
}
- (void)configurePictureInPicture {
    self.pipController=[[AVPictureInPictureController alloc] initWithPlayerLayer:self.surface.playerLayer];
    self.pipController.delegate=self;
    self.pipButton.hidden=self.pipController==nil;
}
- (void)togglePictureInPicture {
    if (self.pipController.isPictureInPictureActive) {
        [self.pipController stopPictureInPicture];
    } else if (self.pipController.isPictureInPicturePossible) {
        [self.pipController startPictureInPicture];
    } else {
        [self showPlayerMessage:@"この動画では現在 PiP を開始できません。"];
    }
}
- (void)showPlayerMessage:(NSString *)message {
    if (self.closed || !self.viewIfLoaded.window || self.presentedViewController) return;
    UIAlertController *alert=[UIAlertController alertControllerWithTitle:@"動画の再生" message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"閉じる" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}
- (UIPresentationController *)presentationControllerForPresentedViewController:(UIViewController *)presented
    presentingViewController:(UIViewController *)presenting sourceViewController:(UIViewController *)source {
    return [[XEPlayerPanelPresentation alloc] initWithPresentedViewController:presented presentingViewController:presenting];
}

- (void)viewDidLoad {
    [super viewDidLoad]; self.view.backgroundColor=UIColor.systemBackgroundColor;
    [self updateSpeedMenu];
    self.title=@"XEnhanced プレイヤー";
    self.navigationItem.leftBarButtonItem=[[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self action:@selector(closePlayer)];
    self.surface=[XEPlayerSurface new];
    self.surface.backgroundColor=UIColor.blackColor;
    self.surface.playerLayer.player=self.ownedPlayer;
    self.surface.playerLayer.videoGravity=[XEPrefs() boolForKey:XEPlayerFillKey]?AVLayerVideoGravityResizeAspectFill:AVLayerVideoGravityResizeAspect;
    if ([XEPrefs() boolForKey:XEPlayerNoCaptionsKey]) {
        AVPlayerItem *item=self.ownedPlayer.currentItem;
        AVAsset *asset=item.asset;
        [asset loadValuesAsynchronouslyForKeys:@[@"availableMediaCharacteristicsWithMediaSelectionOptions"] completionHandler:^{
            NSError *error=nil;
            if ([asset statusOfValueForKey:@"availableMediaCharacteristicsWithMediaSelectionOptions" error:&error]!=AVKeyValueStatusLoaded) return;
            AVMediaSelectionGroup *group=[asset mediaSelectionGroupForMediaCharacteristic:AVMediaCharacteristicLegible];
            if (group.allowsEmptySelection) dispatch_async(dispatch_get_main_queue(),^{ [item selectMediaOption:nil inMediaSelectionGroup:group]; });
        }];
    }
    self.playButton=[UIButton buttonWithType:UIButtonTypeSystem];
    [self.playButton addTarget:self action:@selector(togglePlayback) forControlEvents:UIControlEventTouchUpInside];
    self.pipButton=[UIButton buttonWithType:UIButtonTypeSystem];
    [self.pipButton setImage:[UIImage systemImageNamed:@"pip.enter"] forState:UIControlStateNormal];
    self.pipButton.accessibilityLabel=@"ピクチャ・イン・ピクチャ";
    self.pipButton.hidden=YES;
    [self.pipButton addTarget:self action:@selector(togglePictureInPicture) forControlEvents:UIControlEventTouchUpInside];

    self.seekSlider=[UISlider new];
    self.seekSlider.accessibilityLabel=@"再生位置";
    [self.seekSlider addTarget:self action:@selector(seekChanged:) forControlEvents:UIControlEventValueChanged];
    [self.seekSlider addTarget:self action:@selector(seekToSlider:) forControlEvents:UIControlEventTouchUpInside|UIControlEventTouchUpOutside];
    [self.seekSlider addTarget:self action:@selector(seekCancelled:) forControlEvents:UIControlEventTouchCancel];

    UIStackView *controls=[[UIStackView alloc] initWithArrangedSubviews:@[self.playButton,self.seekSlider,self.pipButton]];
    controls.spacing=8;
    controls.layoutMargins=UIEdgeInsetsMake(0,12,0,12);
    controls.layoutMarginsRelativeArrangement=YES;
    UIStackView *panel=[[UIStackView alloc] initWithArrangedSubviews:@[self.surface,controls]];
    panel.axis=UILayoutConstraintAxisVertical;
    panel.translatesAutoresizingMaskIntoConstraints=NO;
    [self.view addSubview:panel];
    UILayoutGuide *bounds=self.view.safeAreaLayoutGuide;
    NSLayoutConstraint *pipWidth=[self.pipButton.widthAnchor constraintEqualToConstant:44];
    pipWidth.priority=UILayoutPriorityDefaultHigh;
    [NSLayoutConstraint activateConstraints:@[
        [panel.leadingAnchor constraintEqualToAnchor:bounds.leadingAnchor],
        [panel.trailingAnchor constraintEqualToAnchor:bounds.trailingAnchor],
        [panel.topAnchor constraintEqualToAnchor:bounds.topAnchor],
        [panel.bottomAnchor constraintEqualToAnchor:bounds.bottomAnchor],
        [controls.heightAnchor constraintEqualToConstant:48],
        [self.playButton.widthAnchor constraintEqualToConstant:44],
        pipWidth
    ]];

    __weak typeof(self) weak=self;
    self.timeObserver=[self.ownedPlayer addPeriodicTimeObserverForInterval:CMTimeMake(1,4)
        queue:dispatch_get_main_queue() usingBlock:^(CMTime time){ [weak refreshTransport:time]; }];
    self.failureObserver=[NSNotificationCenter.defaultCenter addObserverForName:AVPlayerItemFailedToPlayToEndTimeNotification
        object:self.ownedPlayer.currentItem queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *note) {
            [weak showPlayerMessage:@"動画の読み込みに失敗しました。"];
        }];
    [self refreshTransport:self.ownedPlayer.currentTime];
}
- (void)closePlayer {
    if (self.pipActive) { // まずシステムの PiP コントロール経由でプレイヤーに戻る。
        UIAlertController *alert=[UIAlertController alertControllerWithTitle:@"PiP再生中" message:@"小窓の終了ボタンを押してからプレイヤーを閉じてください。" preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:nil]]; [self presentViewController:alert animated:YES completion:nil]; return;
    }
    [self finish]; [self dismissViewControllerAnimated:YES completion:nil];
}
- (void)finish {
    if (self.closed) return; self.closed=YES;
    if ([XEPrefs() boolForKey:XEPlayerResumeKey] && self.resumeKey.length) {
        double t=CMTimeGetSeconds(self.ownedPlayer.currentTime), duration=CMTimeGetSeconds(self.ownedPlayer.currentItem.duration);
        if (!XEPlayerPositions) XEPlayerPositions=[NSMutableDictionary new];
        if (XEPlayerPositions.count>=64 && !XEPlayerPositions[self.resumeKey]) [XEPlayerPositions removeAllObjects];
        if (isfinite(t) && t>1 && (!isfinite(duration) || t<duration-2)) XEPlayerPositions[self.resumeKey]=@(t); else [XEPlayerPositions removeObjectForKey:self.resumeKey];
    }
    if (self.timeObserver) {
        [self.ownedPlayer removeTimeObserver:self.timeObserver];
        self.timeObserver=nil;
    }
    if (self.pipController.isPictureInPictureActive) [self.pipController stopPictureInPicture];
    self.pipController.delegate=nil;
    self.pipController=nil;
    [self.ownedPlayer pause];
    self.surface.playerLayer.player=nil;
    if (self.failureObserver) { [NSNotificationCenter.defaultCenter removeObserver:self.failureObserver]; self.failureObserver=nil; }
    AVAudioSession *audio=AVAudioSession.sharedInstance;
    if (self.changedAudio && [audio.category isEqual:AVAudioSessionCategoryPlayback] && [audio.mode isEqual:AVAudioSessionModeMoviePlayback]) {
        [audio setCategory:self.priorCategory mode:self.priorMode ?: AVAudioSessionModeDefault options:self.priorOptions error:nil];
    }
    self.changedAudio=NO;
}
- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
    if (self.isBeingDismissed || self.navigationController.isBeingDismissed) [self finish];
}
- (void)dealloc {
    if (_timeObserver) [_ownedPlayer removeTimeObserver:_timeObserver];
    if (_failureObserver) [NSNotificationCenter.defaultCenter removeObserver:_failureObserver];
}
- (void)pictureInPictureControllerWillStartPictureInPicture:(AVPictureInPictureController *)controller { self.pipActive=YES; }
- (void)pictureInPictureController:(AVPictureInPictureController *)controller failedToStartPictureInPictureWithError:(NSError *)error {
    self.pipActive=NO;
    [self showPlayerMessage:@"PiP を開始できませんでした。"];
}
- (void)pictureInPictureControllerDidStopPictureInPicture:(AVPictureInPictureController *)controller { self.pipActive=NO; }
- (void)pictureInPictureController:(AVPictureInPictureController *)controller
    restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:(void (^)(BOOL))completionHandler {
    completionHandler(self.viewIfLoaded.window!=nil && !self.closed);
}
@end
static void XEStandardPlayback(UIWindow *window, NSArray<NSURL *> *urls, NSUInteger attempt) {
    if (!window || !urls.count || UIApplication.sharedApplication.applicationState!=UIApplicationStateActive) return;
    UIViewController *top=XEVideoPresenter(window);
    if (!top || top.isBeingPresented || top.isBeingDismissed || top.presentedViewController) {
        if (attempt<25) dispatch_after(dispatch_time(DISPATCH_TIME_NOW,200*NSEC_PER_MSEC),dispatch_get_main_queue(),^{ XEStandardPlayback(window,urls,attempt+1); });
        return;
    }
    if (urls.count>1) {
        UIAlertController *sheet=[UIAlertController alertControllerWithTitle:@"再生する動画" message:nil preferredStyle:UIAlertControllerStyleActionSheet];
        [urls enumerateObjectsUsingBlock:^(NSURL *url, NSUInteger i, BOOL *stop){
            [sheet addAction:[UIAlertAction actionWithTitle:[NSString stringWithFormat:@"動画 %lu",(unsigned long)i+1] style:UIAlertActionStyleDefault handler:^(UIAlertAction *a){ dispatch_after(dispatch_time(DISPATCH_TIME_NOW,350*NSEC_PER_MSEC),dispatch_get_main_queue(),^{ XEStandardPlayback(window,@[url],0); }); }]];
        }];
        [sheet addAction:[UIAlertAction actionWithTitle:@"キャンセル" style:UIAlertActionStyleCancel handler:nil]]; XEVideoAnchor(sheet,top); [top presentViewController:sheet animated:YES completion:nil]; return;
    }
    NSURL *url=urls.firstObject; if (!XEVideoURLAllowed(url)) return;
    XEStandardPlayer *screen=[XEStandardPlayer new];
    screen.ownedPlayer=[AVPlayer playerWithURL:url];
    screen.playbackSpeed=XEPreferredPlayerRate();
    objc_setAssociatedObject(screen.ownedPlayer,&XEDedicatedRateKey,@(screen.playbackSpeed),OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    screen.resumeKey=[NSString stringWithFormat:@"%@%@",url.host ?: @"",url.path ?: @""];
    screen.ownedPlayer.audiovisualBackgroundPlaybackPolicy=AVPlayerAudiovisualBackgroundPlaybackPolicyPauses;
    UINavigationController *navigation=[[UINavigationController alloc] initWithRootViewController:screen];
    navigation.modalPresentationStyle=UIModalPresentationCustom;
    navigation.transitioningDelegate=screen;
    [top presentViewController:navigation animated:YES completion:^{
        if (screen.closed) return;
        BOOL pip=[XEPrefs() boolForKey:XEPiPKey] && XEHasAudioBackgroundMode() &&
            [AVPictureInPictureController isPictureInPictureSupported];
        if (pip && [screen prepareAudio]) {
            [screen configurePictureInPicture];
            screen.ownedPlayer.audiovisualBackgroundPlaybackPolicy=AVPlayerAudiovisualBackgroundPlaybackPolicyAutomatic;
        }
        if (@available(iOS 16.0,*)) screen.ownedPlayer.defaultRate=screen.playbackSpeed;
        dispatch_block_t play=^{
            if (screen.closed) return;
            [screen.ownedPlayer playImmediatelyAtRate:screen.playbackSpeed];
        };
        double resume=[XEPrefs() boolForKey:XEPlayerResumeKey]?[XEPlayerPositions[screen.resumeKey] doubleValue]:0;
        if (resume>1 && isfinite(resume)) {
            [screen.ownedPlayer seekToTime:CMTimeMakeWithSeconds(resume,600) completionHandler:^(BOOL finished){
                dispatch_async(dispatch_get_main_queue(),play);
            }];
        } else {
            play();
        }
    }];
}
typedef void (^XEAddPostAction)(NSString *title, NSString *imageName, dispatch_block_t action);

// 両エントリポイントは同じポストからアクションを構築し、同じ設定に従う。
static void XEAddPostActions(id status, id entityURL, UIWindow *window, XEAddPostAction add) {
    if (!window) return;
    NSArray<NSURL *> *urls=XEVideoURLs(status,NO);
    NSArray<NSURL *> *playURLs=[XEPrefs() boolForKey:XEPlayerHighestKey]?XEVideoURLs(status,YES):urls;
    id media=XEPostMediaEntities(status);
    BOOL hasVideo=urls.count>0 && [XEPrefs() boolForKey:XEVideoEnabledKey];
    NSMutableArray<NSURL *> *images=[NSMutableArray array];
    if ([XEPrefs() boolForKey:XEImageEnabledKey] && [media isKindOfClass:NSArray.class]) {
        for (id entity in (NSArray *)media) {
            if (XEGet(entity,@"videoInfo")) continue;
            NSURL *url=XEOriginalImageURL(XEVideoURL(XEGet(entity,@"mediaURL")));
            if (url && ![images containsObject:url]) [images addObject:url];
        }
    }
    NSString *text=([XEPrefs() boolForKey:XECardKey] || [XEPrefs() boolForKey:XECopyTextKey])?XEPostText(status):nil;
    NSString *name=XEStatusAuthorName(status);
    NSString *profile=[XEPrefs() boolForKey:XECopyProfileKey]?XEProfileURL(name):nil;
    NSURL *webPost=[XEPrefs() boolForKey:XESafariPostKey]?(XEWebPostURL(entityURL) ?: XEStatusPermalink(status)):nil;

    __weak UIWindow *menuWindow=window;
    if (profile.length) add(@"投稿者のプロフィールURLをコピー（XEnhanced）",@"copy_stroke",^{
        UIPasteboard.generalPasteboard.string=profile;
    });
    if (text.length && [XEPrefs() boolForKey:XECopyTextKey]) add(@"ポスト本文をコピー（XEnhanced）",@"copy_stroke",^{
        UIPasteboard.generalPasteboard.string=text;
    });
    if (webPost) add(@"ポストをWebで開く（XEnhanced）",@"link_stroke",^{
        XEOpenWebPost(menuWindow,webPost,0);
    });
    if ([XEPrefs() boolForKey:XECardKey] && (text.length || ([media isKindOfClass:NSArray.class] && [media count]))) {
        NSDictionary *card=XECardData(status,text,name);
        add(@"ポストを画像化（XEnhanced）",@"arrow_down_circle_stroke",^{ XEPostImage(menuWindow,card); });
    }
    if (playURLs.count && ([XEPrefs() boolForKey:XEPiPKey] || [XEPrefs() boolForKey:XEPlayerEnabledKey])) {
        add(@"専用プレイヤーで再生（XEnhanced）",@"play_circle_stroke",^{ XEStandardPlayback(menuWindow,playURLs,0); });
    }
    if (hasVideo) add(@"動画を保存（XEnhanced）",@"arrow_down_circle_stroke",^{ XEMediaShowChoices(menuWindow,urls,0,NO); });
    if (images.count) {
        NSArray *choices=images.copy;
        add(@"原画質の画像を保存（XEnhanced）",@"arrow_down_circle_stroke",^{ XEMediaShowChoices(menuWindow,choices,0,YES); });
    }
    NSMutableArray *batch=[NSMutableArray new];
    if (hasVideo) for (NSURL *url in urls) [batch addObject:@{@"url":url,@"image":@NO}];
    for (NSURL *url in images) [batch addObject:@{@"url":url,@"image":@YES}];
    if (batch.count>1 && batch.count<=XEMediaLimit) {
        NSArray *entries=batch.copy;
        add(@"メディアを一括保存（XEnhanced）",@"arrow_down_circle_stroke",^{ XEMediaBatchStart(menuWindow,entries,0); });
    }
}

static NSArray *(*XEOrigVideoMenu)(id,SEL,id,id,id,id,id,NSUInteger,id,id);
static void (*XEOrigShareHold)(UIView *,SEL,UILongPressGestureRecognizer *);

static NSArray *XEVideoMenu(UIViewController *self,SEL cmd,id status,id account,
    id shareableEntity,id entityURL,id source,NSUInteger options,id scribeComponent,id doneBlock) {
    NSArray *items=XEOrigVideoMenu(self,cmd,status,account,shareableEntity,entityURL,source,options,scribeComponent,doneBlock);
    if (!NSThread.isMainThread || (items && ![items isKindOfClass:NSArray.class])) return items;
    Class itemClass=NSClassFromString(@"TFNActionItem");
    SEL factory=NSSelectorFromString(@"actionItemWithTitle:imageName:action:");
    Class meta=itemClass?object_getClass(itemClass):Nil;
    if (!XEHasObjectReturn(meta,factory,5)) return items;
    Method method=class_getInstanceMethod(meta,factory);
    for (unsigned int i=2;i<5;i++) if (!XEArgumentMatches(method,i,"@")) return items;
    NSMutableArray *result=items?[items mutableCopy]:[NSMutableArray new];
    XEAddPostActions(status,entityURL,XEVideoWindow(self),^(NSString *title,NSString *image,dispatch_block_t action){
        for (id item in result) if ([XEGet(item,@"title") isEqual:title]) return;
        id item=((id (*)(id,SEL,NSString *,NSString *,dispatch_block_t))method_getImplementation(method))(
            itemClass,factory,title,image,^{
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW,350*NSEC_PER_MSEC),dispatch_get_main_queue(),action);
            });
        if (item) [result insertObject:item atIndex:result.count?result.count-1:0];
    });
    return result.count==items.count ? items : result.copy;
}

static id XEStatusFromMenuModel(id model) {
    if (XEInstanceOfNamedClass(model,@"TFNTwitterStatus")) return model;
    for (NSString *getter in @[@"tweet",@"status"]) {
        id status=XEGet(model,getter);
        if (XEInstanceOfNamedClass(status,@"TFNTwitterStatus")) return status;
    }
    return nil;
}

static id XEStatusForShareButton(UIView *button) {
    for (UIView *view=button.superview;view;view=view.superview) {
        BOOL post=XEIsPostView(view);
        if (post || XEInstanceOfNamedClass(view,@"TTAStatusInlineActionsView") ||
            XEInstanceOfNamedClass(view,@"T1StatusInlineActionsView")) {
            id status=XEStatusFromMenuModel(XEGet(view,@"viewModel"));
            if (status) return status;
            if (post) {
                // ポストビュー自身のイベントハンドラがそのモデルを持つことがある。
                id handler=XEGet(view,@"eventHandler");
                return XEStatusFromMenuModel(XEGet(handler,@"viewModel"));
            }
        }
        if ([view isKindOfClass:UIScrollView.class]) break;
    }
    return nil;
}

static void XEShareHold(UIView *button, SEL cmd, UILongPressGestureRecognizer *gesture) {
    if (!NSThread.isMainThread || XEOrigVideoMenu || gesture.state!=UIGestureRecognizerStateBegan) {
        XEOrigShareHold(button,cmd,gesture);
        return;
    }
    UIWindow *window=button.window;
    id status=XEStatusForShareButton(button);
    UIViewController *top=status?XEVideoPresenter(window):nil;
    if (top) {
        UIAlertController *sheet=[UIAlertController alertControllerWithTitle:@"XEnhanced"
            message:nil preferredStyle:UIAlertControllerStyleActionSheet];
        XEAddPostActions(status,nil,window,^(NSString *title,NSString *image,dispatch_block_t action){
            [sheet addAction:[UIAlertAction actionWithTitle:title style:UIAlertActionStyleDefault
                handler:^(UIAlertAction *item){
                    dispatch_after(dispatch_time(DISPATCH_TIME_NOW,350*NSEC_PER_MSEC),dispatch_get_main_queue(),action);
                }]];
        });
        if (sheet.actions.count) {
            [sheet addAction:[UIAlertAction actionWithTitle:@"キャンセル" style:UIAlertActionStyleCancel handler:nil]];
            XEVideoAnchor(sheet,top);
            [top presentViewController:sheet animated:YES completion:nil];
            return;
        }
    }
    XEOrigShareHold(button,cmd,gesture);
}

static void XEInstallVideoMenu(void) {
    if (XEOrigVideoMenu) return;
    Class cls=UIViewController.class;
    SEL sel=NSSelectorFromString(@"_t1_actionItemsForStatus:account:shareableEntity:entityURL:source:options:scribeComponent:doneBlock:");
    Method method=class_getInstanceMethod(cls,sel);
    if (method && XEHasObjectReturn(cls,sel,10)) {
        unsigned int index=2;
        for (;index<10;index++) if (!XEArgumentMatches(method,index,index==7?"QL":"@")) break;
        if (index==10)
            XEOrigVideoMenu=(__typeof__(XEOrigVideoMenu))XEReplace(cls,sel,(IMP)XEVideoMenu);
    }
    if (XEOrigVideoMenu || XEOrigShareHold) return;
    cls=NSClassFromString(@"TTAStatusInlineShareButton");
    sel=NSSelectorFromString(@"didLongPressActionButton:");
    method=cls?class_getInstanceMethod(cls,sel):NULL;
    if (!method || method_getNumberOfArguments(method)!=3 || !XEArgumentMatches(method,2,"@")) return;
    char returnType[16]={0};
    method_getReturnType(method,returnType,sizeof(returnType));
    if (strcmp(returnType,"v")!=0) return;
    XEOrigShareHold=(__typeof__(XEOrigShareHold))XEReplace(cls,sel,(IMP)XEShareHold);
}

static id (*XEOrigProfileMenu)(UIViewController *, SEL, id);
static id (*XEOrigProfileFollowCount)(id, SEL, id, id, NSNumber *, BOOL);
static id (*XEOrigProfilePostCount)(id, SEL);

static void XEProfileCopySheet(UIWindow *window, NSDictionary<NSString *,NSString *> *values, NSUInteger attempt) {
    if (!window || window.windowScene.activationState!=UISceneActivationStateForegroundActive) return;
    UIViewController *top=XEVideoPresenter(window);
    if (!top) {
        if (attempt<25) dispatch_after(dispatch_time(DISPATCH_TIME_NOW,200*NSEC_PER_MSEC),dispatch_get_main_queue(), ^{
            XEProfileCopySheet(window,values,attempt+1);
        });
        return;
    }
    if ([top isKindOfClass:SFSafariViewController.class]) return;
    UIAlertController *sheet=[UIAlertController alertControllerWithTitle:@"プロフィール情報をコピー"
        message:nil preferredStyle:UIAlertControllerStyleActionSheet];
    for (NSString *title in @[@"表示名",@"ユーザー名",@"自己紹介",@"場所",@"ウェブサイト",@"プロフィールURL"]) {
        NSString *value=values[title];
        if (value.length) [sheet addAction:[UIAlertAction actionWithTitle:title style:UIAlertActionStyleDefault
            handler:^(UIAlertAction *action){ UIPasteboard.generalPasteboard.string=value; }]];
    }
    [sheet addAction:[UIAlertAction actionWithTitle:@"キャンセル" style:UIAlertActionStyleCancel handler:nil]];
    XEVideoAnchor(sheet,top);
    [top presentViewController:sheet animated:YES completion:nil];
}

static id XEProfileMenu(UIViewController *owner, SEL cmd, id sender) {
    id items=XEOrigProfileMenu(owner,cmd,sender);
    if (!NSThread.isMainThread || ![XEPrefs() boolForKey:XECopyProfileDetailsKey] ||
        ![items isKindOfClass:NSArray.class]) return items;
    Class itemClass=NSClassFromString(@"TFNActionItem");
    SEL factory=NSSelectorFromString(@"actionItemWithTitle:imageName:action:");
    Class meta=itemClass?object_getClass(itemClass):Nil;
    if (!itemClass || ![[items firstObject] isKindOfClass:itemClass] ||
        !XEHasObjectReturn(meta,factory,5)) return items;
    Method method=class_getInstanceMethod(meta,factory);
    for (unsigned int i=2;i<5;i++) if (!XEArgumentMatches(method,i,"@")) return items;
    NSString *title=@"プロフィール情報をコピー（XEnhanced）";
    for (id item in items) if ([XEGet(item,@"title") isEqual:title]) return items;

    id model=XEGet(owner,@"viewModel");
    if (!XEInstanceOfNamedClass(model,@"T1ProfileUserViewModel")) return items;
    NSDictionary<NSString *,NSString *> *fields=@{@"fullName":@"表示名",@"username":@"ユーザー名",
        @"bio":@"自己紹介",@"location":@"場所",@"url":@"ウェブサイト"};
    NSMutableDictionary<NSString *,NSString *> *values=[NSMutableDictionary new];
    for (NSString *field in fields) {
        NSString *value=XEString(XEGet(model,field));
        if (value.length) values[fields[field]]=[value copy];
    }
    NSString *profileURL=XEProfileURL(values[@"ユーザー名"]);
    if (profileURL) values[@"プロフィールURL"]=profileURL;
    if (!values.count) return items;
    NSDictionary *snapshot=values.copy;
    __weak UIWindow *window=owner.viewIfLoaded.window;
    if (!window) return items;
    id action=((id (*)(id,SEL,NSString *,NSString *,void (^)(void)))method_getImplementation(method))(
        itemClass,factory,title,@"copy_stroke",^{
            dispatch_async(dispatch_get_main_queue(), ^{ XEProfileCopySheet(window,snapshot,0); });
        });
    if (!action) return items;
    return [items arrayByAddingObject:action];
}

static NSRange XEProfileCountRange(NSString *text, NSNumber *count, NSString **full) {
    NSRange missing=NSMakeRange(NSNotFound,0);
    if (![count isKindOfClass:NSNumber.class]) return missing;
    NSString *shortCount=XEString(XEGet(count,@"tfs_twitterAbbreviated"));
    if (!shortCount.length) return missing;
    NSString *expanded=[NSNumberFormatter localizedStringFromNumber:count numberStyle:NSNumberFormatterDecimalStyle];
    if (!expanded.length || [shortCount isEqualToString:expanded]) return missing;
    NSRange range=[text rangeOfString:shortCount];
    if (range.location==NSNotFound) return missing;
    if ([text rangeOfString:shortCount options:NSBackwardsSearch].location!=range.location) return missing;
    *full=expanded;
    return range;
}

static id XEProfileFollowCount(id owner, SEL cmd, id label, id singular, NSNumber *count, BOOL highlighted) {
    id original=XEOrigProfileFollowCount(owner,cmd,label,singular,count,highlighted);
    if (!NSThread.isMainThread || ![XEPrefs() boolForKey:XEExactProfileCountsKey] ||
        ![original isKindOfClass:NSAttributedString.class]) return original;
    NSString *full=nil;
    NSRange range=XEProfileCountRange([original string],count,&full);
    if (range.location==NSNotFound) return original;
    NSMutableAttributedString *updated=[original mutableCopy];
    [updated replaceCharactersInRange:range withString:full];
    return updated.copy;
}

static id XEProfilePostCount(id owner, SEL cmd) {
    id original=XEOrigProfilePostCount(owner,cmd);
    if (!NSThread.isMainThread || ![XEPrefs() boolForKey:XEExactProfileCountsKey] ||
        ![original isKindOfClass:NSString.class]) return original;
    NSString *full=nil;
    NSRange range=XEProfileCountRange(original,XEGet(XEGet(owner,@"viewModel"),@"tweetCount"),&full);
    if (range.location==NSNotFound) return original;
    return [original stringByReplacingCharactersInRange:range withString:full];
}

static void XEInstallProfileFeatures(void) {
    Class cls=NSClassFromString(@"T1ProfileHeaderViewController");
    SEL selector=NSSelectorFromString(@"profileMoreActionsBaseActionItemsWithSender:");
    if (!XEOrigProfileMenu && XEHasObjectReturn(cls,selector,3) &&
        XEArgumentMatches(class_getInstanceMethod(cls,selector),2,"@")) {
        XEOrigProfileMenu=(__typeof__(XEOrigProfileMenu))XEReplace(cls,selector,(IMP)XEProfileMenu);
    }
    cls=NSClassFromString(@"T1ProfileFriendsFollowingViewModel");
    selector=NSSelectorFromString(@"_t1_followCountTextWithLabel:singularLabel:count:highlighted:");
    if (!XEOrigProfileFollowCount && XEHasObjectReturn(cls,selector,6)) {
        Method method=class_getInstanceMethod(cls,selector);
        if (XEArgumentMatches(method,2,"@") && XEArgumentMatches(method,3,"@") &&
            XEArgumentMatches(method,4,"@") && XEArgumentMatches(method,5,"Bc")) {
            XEOrigProfileFollowCount=(__typeof__(XEOrigProfileFollowCount))XEReplace(cls,selector,(IMP)XEProfileFollowCount);
        }
    }
    cls=NSClassFromString(@"T1ProfileDisplayNormalMainContentProvider");
    selector=NSSelectorFromString(@"_tweetsSubtitle");
    if (!XEOrigProfilePostCount && XEHasObjectReturn(cls,selector,2)) {
        XEOrigProfilePostCount=(__typeof__(XEOrigProfilePostCount))XEReplace(cls,selector,(IMP)XEProfilePostCount);
    }
}

// ローカルな表示設定。リクエスト／レスポンスや認証は変更しない。
static BOOL (*XEOrigCardHidden)(id, SEL);
static BOOL XEPromotedCardHidden(id object, SEL selector) {
    BOOL hidden=XEOrigCardHidden(object,selector);
    if (hidden || ![XEPrefs() boolForKey:XEHidePromotedKey]) return hidden;
    return XEBool(object,@"isPromoted");
}
static BOOL XEHasBoolGetter(Class cls, SEL selector) {
    Method m=cls ? class_getInstanceMethod(cls,selector) : NULL;
    if (!m || method_getNumberOfArguments(m)!=2) return NO;
    char type[8]={0}; method_getReturnType(m,type,sizeof(type));
    return type[0]=='B' || type[0]=='c';
}
static void XEInstallPromotedCards(void) {
    if (XEOrigCardHidden) return;
    Class cls=NSClassFromString(@"TFNTwitterStatus");
    SEL hidden=NSSelectorFromString(@"isCardHidden");
    SEL promoted=NSSelectorFromString(@"isPromoted");
    if (!XEHasBoolGetter(cls,hidden) || !XEHasBoolGetter(cls,promoted)) return;
    XEOrigCardHidden=(__typeof__(XEOrigCardHidden))XEReplace(cls,hidden,(IMP)XEPromotedCardHidden);
}

// Display-only promoted item filtering, inspired by NeoFreeBird's section-level approach.
// Only explicit promotion metadata is used; no account, network or subscription changes.
static id XEAdObjectIvar(id object, const char *name) {
    if (!object) return nil;
    Ivar ivar=class_getInstanceVariable(object_getClass(object),name);
    const char *type=ivar ? ivar_getTypeEncoding(ivar):NULL;
    return type && type[0]=='@' ? object_getIvar(object,ivar):nil;
}
static id XEAdUnwrap(id item) {
    Class wrapper=NSClassFromString(@"TFNDataViewItem");
    return wrapper && [item isKindOfClass:wrapper] ? (XEGet(item,@"item") ?: item):item;
}
static BOOL XEAdIsPromotedItem(id item) {
    item=XEAdUnwrap(item);
    if (!item) return NO;
    if (XEBool(item,@"isPromoted")) return YES;
    id status=XEGet(item,@"status") ?: XEAdObjectIvar(item,"status");
    if (status && XEBool(status,@"isPromoted")) return YES;
    NSString *name=NSStringFromClass([item classForCoder]);
    if ([name isEqualToString:@"TwitterURT.URTTimelineGoogleNativeAdViewModel"] ||
        [name isEqualToString:@"URTTimelineGoogleNativeAdViewModel"]) return YES;
    id scribe=XEGet(item,@"scribeItem");
    if ([scribe isKindOfClass:NSDictionary.class]) {
        id identifier=scribe[@"promoted_id"];
        if (identifier && identifier!=NSNull.null && (![identifier isKindOfClass:NSString.class] || [identifier length])) return YES;
    }
    BOOL trend=[name isEqualToString:@"TwitterURT.URTTimelineTrendViewModel"] ||
        [name isEqualToString:@"TwitterURT.URTTimelineEventSummaryViewModel"];
    if (trend) {
        id promotion=XEGet(item,@"promotedContent") ?: XEAdObjectIvar(item,"promotedContent");
        if (promotion && promotion!=NSNull.null) return YES;
    }
    return NO;
}
static NSArray *XEFilterPromotedSections(NSArray *sections) {
    if (![XEPrefs() boolForKey:XEHidePromotedKey] || ![sections isKindOfClass:NSArray.class]) return sections;
    NSMutableArray *result=[NSMutableArray arrayWithCapacity:sections.count];
    NSUInteger removed=0;
    for (id section in sections) {
        if (![section isKindOfClass:NSArray.class]) { [result addObject:section]; continue; }
        NSMutableArray *kept=[NSMutableArray arrayWithCapacity:[section count]];
        NSUInteger before=removed;
        for (id item in section) {
            if (XEAdIsPromotedItem(item)) { removed++; continue; }
            [kept addObject:item];
        }
        // Keep section indices stable for native updates, even if a section becomes empty.
        [result addObject:removed==before ? section:kept.copy];
    }
    if (!removed) return sections;
    static atomic_ulong filteredCount;
    unsigned long count=atomic_fetch_add(&filteredCount,1);
    if (count<8 || count%100==0) NSLog(@"[XEnhanced] promoted display items filtered: %lu",(unsigned long)removed);
    return result.copy;
}
static void (*XEOrigAdSetSections)(id,SEL,id,BOOL);
static void (*XEOrigAdUpdateSections)(id,SEL,id,id,long long,id);
static void XEAdSetSections(id owner, SEL cmd, id sections, BOOL restore) {
    XEOrigAdSetSections(owner,cmd,XEFilterPromotedSections(sections),restore);
}
static void XEAdUpdateSections(id owner, SEL cmd, id sections, id identifiers, long long animation, id completion) {
    XEOrigAdUpdateSections(owner,cmd,XEFilterPromotedSections(sections),identifiers,animation,completion);
}
static BOOL XEAdVoidSignature(Method method, unsigned int count) {
    if (!method || method_getNumberOfArguments(method)!=count) return NO;
    char type[16]={0}; method_getReturnType(method,type,sizeof(type));
    return type[0]=='v';
}
static void XEInstallAdSections(void) {
    Class cls=NSClassFromString(@"TFNItemsDataViewController");
    SEL sel=NSSelectorFromString(@"setSections:restoreScrollPosition:");
    Method m=cls?class_getInstanceMethod(cls,sel):NULL;
    if (!XEOrigAdSetSections && XEAdVoidSignature(m,4) && XEArgumentMatches(m,2,"@") && XEArgumentMatches(m,3,"Bc")) {
        XEOrigAdSetSections=(__typeof__(XEOrigAdSetSections))XEReplace(cls,sel,(IMP)XEAdSetSections);
        if (XEOrigAdSetSections) NSLog(@"[XEnhanced] promoted section set hook installed");
    }
    sel=NSSelectorFromString(@"updateSections:reconfigureItemIdentifiers:withRowAnimation:completion:");
    m=cls?class_getInstanceMethod(cls,sel):NULL;
    if (!XEOrigAdUpdateSections && XEAdVoidSignature(m,6) && XEArgumentMatches(m,2,"@") &&
        XEArgumentMatches(m,3,"@") && XEArgumentMatches(m,4,"q") && XEArgumentMatches(m,5,"@")) {
        XEOrigAdUpdateSections=(__typeof__(XEOrigAdUpdateSections))XEReplace(cls,sel,(IMP)XEAdUpdateSections);
        if (XEOrigAdUpdateSections) NSLog(@"[XEnhanced] promoted section update hook installed");
    }
}

// Restore the native post-translation UI preference shipped in X 12.49.
// Leave automatic translation, other switches, access checks and requests untouched.
static BOOL XEGrokPostSwitch(id key) {
    return [key isKindOfClass:NSString.class] &&
        ([key isEqualToString:@"grok_translations_post_translation_is_enabled"] ||
         [key isEqualToString:@"grok_translations_post_inline_translation_is_enabled"]);
}
// NeoFreeBird's media-carousel rules identify these three native feature switches.
// X 12.49 ships them enabled for iPhone; preserve that UI when an experiment
// selects the legacy grid. Do not override iPad or unrelated feature switches.
static BOOL XEPhoneMediaCarouselSwitch(id key) {
    if (UIDevice.currentDevice.userInterfaceIdiom != UIUserInterfaceIdiomPhone ||
        ![key isKindOfClass:NSString.class]) return NO;
    return [key isEqualToString:@"ios_ui_multi_media_carousel_enabled"] ||
           [key isEqualToString:@"ios_ui_multi_media_carousel_avatar_avoidance_enabled"] ||
           [key isEqualToString:@"ios_ui_quote_tweet_multi_media_carousel_enabled"];
}
static BOOL XEForceNativeDisplaySwitch(id key) {
    return XEGrokPostSwitch(key) || XEPhoneMediaCarouselSwitch(key);
}
static NSMutableSet<NSString *> *XEGrokInstalled;
static void XEInstallGrokSwitch(Class cls, NSString *name, BOOL objectResult) {
    if (!cls) return;
    SEL sel=NSSelectorFromString(name);
    Method m=class_getInstanceMethod(cls,sel);
    if (!m || method_getNumberOfArguments(m)!=3 || !XEArgumentMatches(m,2,"@")) return;
    char type[16]={0}; method_getReturnType(m,type,sizeof(type));
    if (objectResult ? type[0]!='@':(type[0]!='B' && type[0]!='c')) return;
    if (!XEGrokInstalled) XEGrokInstalled=[NSMutableSet set];
    NSString *identity=[NSString stringWithFormat:@"%@/%@",NSStringFromClass(cls),name];
    if ([XEGrokInstalled containsObject:identity]) return;
    IMP previous=method_getImplementation(m);
    Method inherited=class_getInstanceMethod(class_getSuperclass(cls),sel);
    NSString *parentIdentity=[NSString stringWithFormat:@"%@/%@",NSStringFromClass(class_getSuperclass(cls)),name];
    if (inherited && previous==method_getImplementation(inherited) && [XEGrokInstalled containsObject:parentIdentity]) return;
    IMP replacement=objectResult ? imp_implementationWithBlock(^id(id owner, id key) {
        return XEForceNativeDisplaySwitch(key) ? @YES:((id (*)(id,SEL,id))previous)(owner,sel,key);
    }):imp_implementationWithBlock(^BOOL(id owner, id key) {
        return XEForceNativeDisplaySwitch(key) ? YES:((BOOL (*)(id,SEL,id))previous)(owner,sel,key);
    });
    if (!replacement) return;
    if (!XEReplace(cls,sel,replacement)) { imp_removeBlock(replacement); return; }
    [XEGrokInstalled addObject:identity];
    NSLog(@"[XEnhanced] native display switch installed %@",identity);
}
static void XEInstallGrokTranslation(void) {
    for (NSString *className in @[@"TFSFeatureSwitches",@"TFSInstrumentedFeatureSwitches"]) {
        Class cls=NSClassFromString(className);
        for (NSString *name in @[@"boolForKey:",@"unsafePeekBoolForKey:",@"hasNonDefaultValueForKey:"])
            XEInstallGrokSwitch(cls,name,NO);
        for (NSString *name in @[@"numberForKey:",@"rawValueForKey:"])
            XEInstallGrokSwitch(cls,name,YES);
    }
}

static void XEInstallMediaPreferences(void) { XEInstallPromotedCards(); XEInstallAdSections(); XEInstallGrokTranslation(); XEInstallPlaybackRate(); }

// オプトインの表示ヘルパー。フィードリクエスト、アカウントデータ、認証は変更しない。
@interface XETextRecord : NSObject
@property(nonatomic,strong) UIFont *original;
@property(nonatomic,strong) UIFont *applied;
@end
@implementation XETextRecord
@end
static char XETextRecordKey, XEMarginRecordKey, XEStackRecordKey, XECompactConstraintKey, XECompactResizeTimeKey;
static NSHashTable<NSLayoutConstraint *> *XECompactConstraints;
static NSHashTable<UIScrollView *> *XECompactDirtyLists;
static NSHashTable<UIScrollView *> *XECompactSizingLists;
static char XECompactSizingRecordKey;
static NSArray<UIView *> *XEViewTree(UIView *root, NSUInteger limit);
static UIScrollView *XEContainingList(UIView *v) {
    for (UIView *p=v.superview;p;p=p.superview) if ([p isKindOfClass:UITableView.class] || [p isKindOfClass:UICollectionView.class]) return (UIScrollView *)p;
    return nil;
}
static BOOL XEListUsesAutomaticSizing(UIScrollView *list) {
    if ([list isKindOfClass:UITableView.class]) return ((UITableView *)list).rowHeight==UITableViewAutomaticDimension;
    if ([list isKindOfClass:UICollectionView.class]) {
        UICollectionViewLayout *layout=((UICollectionView *)list).collectionViewLayout;
        return [layout isKindOfClass:UICollectionViewFlowLayout.class] && !CGSizeEqualToSize(((UICollectionViewFlowLayout *)layout).estimatedItemSize,CGSizeZero);
    }
    return NO;
}
static void XECompactSizingMode(UIScrollView *list, BOOL enabled) {
    if (@available(iOS 16.0,*)) {
        NSNumber *record=objc_getAssociatedObject(list,&XECompactSizingRecordKey);
        if ([list isKindOfClass:UITableView.class]) {
            UITableView *tv=(UITableView *)list;
            if (enabled) { if (!record) objc_setAssociatedObject(list,&XECompactSizingRecordKey,@(tv.selfSizingInvalidation),OBJC_ASSOCIATION_RETAIN_NONATOMIC); if (tv.selfSizingInvalidation!=UITableViewSelfSizingInvalidationEnabledIncludingConstraints) tv.selfSizingInvalidation=UITableViewSelfSizingInvalidationEnabledIncludingConstraints; }
            else if (record && tv.selfSizingInvalidation==UITableViewSelfSizingInvalidationEnabledIncludingConstraints) tv.selfSizingInvalidation=(UITableViewSelfSizingInvalidation)record.integerValue;
        } else if ([list isKindOfClass:UICollectionView.class]) {
            UICollectionView *cv=(UICollectionView *)list;
            if (enabled) { if (!record) objc_setAssociatedObject(list,&XECompactSizingRecordKey,@(cv.selfSizingInvalidation),OBJC_ASSOCIATION_RETAIN_NONATOMIC); if (cv.selfSizingInvalidation!=UICollectionViewSelfSizingInvalidationEnabledIncludingConstraints) cv.selfSizingInvalidation=UICollectionViewSelfSizingInvalidationEnabledIncludingConstraints; }
            else if (record && cv.selfSizingInvalidation==UICollectionViewSelfSizingInvalidationEnabledIncludingConstraints) cv.selfSizingInvalidation=(UICollectionViewSelfSizingInvalidation)record.integerValue;
        }
        if (enabled) { if (!XECompactSizingLists) XECompactSizingLists=[NSHashTable weakObjectsHashTable]; [XECompactSizingLists addObject:list]; }
        else { objc_setAssociatedObject(list,&XECompactSizingRecordKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC); [XECompactSizingLists removeObject:list]; }
    }
}
static BOOL XEIsPostView(UIView *v) {
    if (!v) return NO;
    Class status=NSClassFromString(@"T1StandardStatusView"), cell=NSClassFromString(@"T1StatusCell");
    return (status && [v isKindOfClass:status]) || (cell && [v isKindOfClass:cell]) ||
        XEInstanceOfNamedClass(v,@"T1TweetDetailsFocalStatusView") ||
        XEInstanceOfNamedClass(v,@"T1ConversationFocalStatusView");
}
static UIView *XEPostAncestor(UIView *v) {
    for (UIView *p=v;p;p=p.superview) {
        if (XEIsPostView(p)) return p;
    }
    return nil;
}
static void XECompactMark(UIView *v) {
    [v setNeedsLayout];
    [v invalidateIntrinsicContentSize];
    if (!XECompactDirtyLists) XECompactDirtyLists=[NSHashTable weakObjectsHashTable];
    for (UIView *p=v.superview;p;p=p.superview) {
        [p setNeedsLayout];
        if ([p isKindOfClass:UITableView.class] || [p isKindOfClass:UICollectionView.class]) {
            [XECompactDirtyLists addObject:(UIScrollView *)p]; break;
        }
    }
}
// 認識した1つのポスト内での、正の縦方向間隔だけを詰める。
// 必須の間隔は自動サイズリストでのみ対象とし、固定高やメディアサイズはそのまま保つ。
static BOOL XEPostHasManyMedia(UIView *post) {
    // Preserve native layout for any media/card post; do not assume the old model exposes all media.
    if (!post) return NO;
    for (UIView *v=post;v;v=v.superview) {
        if ([v isKindOfClass:UIScrollView.class]) break;
        if (!XEIsPostView(v)) continue;
        id status=XEStatusFromMenuModel(XEGet(v,@"viewModel"));
        if (!status) status=XEStatusFromMenuModel(XEGet(XEGet(v,@"eventHandler"),@"viewModel"));
        if (!status) status=XEStatusFromMenuModel(XEGet(v,@"status"));
        if (XEPostMediaEntities(status).count || XEGet(status,@"card")) return YES;
        for (UIView *child in XEViewTree(v,500)) {
            NSString *name=NSStringFromClass(child.class).lowercaseString;
            if ([name containsString:@"attachment"] || [name containsString:@"carousel"] || [name containsString:@"mosaic"] || [name containsString:@"media"] || [name containsString:@"cardview"] || [child.layer isKindOfClass:AVPlayerLayer.class]) return YES;
        }
    }
    return NO;
}
static BOOL XENativeMediaBranch(UIView *view, UIView *root) {
    for (UIView *p=view;p && p!=root;p=p.superview) {
        NSString *n=NSStringFromClass(p.class).lowercaseString;
        if ([n containsString:@"attachment"] || [n containsString:@"carousel"] ||
            [n containsString:@"media"] || [n containsString:@"gallery"] ||
            [n containsString:@"mosaic"] || [n containsString:@"video"] ||
            [p isKindOfClass:UIScrollView.class] || [p.layer isKindOfClass:AVPlayerLayer.class]) return YES;
    }
    return NO;
}
static void XECompactAdjustConstraints(UIView *v) {
    if (!XECompactConstraints) XECompactConstraints=[NSHashTable weakObjectsHashTable];
    for (NSLayoutConstraint *c in v.constraints) {
        if (!c.active || c.relation!=NSLayoutRelationEqual || fabs(c.multiplier-1)>0.001) continue;
        if (![c.firstItem isKindOfClass:UIView.class] || ![c.secondItem isKindOfClass:UIView.class]) continue;
        UIView *a=c.firstItem,*b=c.secondItem;
        UIView *root=XEPostAncestor(a);
        if (!root || root!=XEPostAncestor(b) || XEPostHasManyMedia(root) || XENativeMediaBranch(a,root) || XENativeMediaBranch(b,root)) continue;
        // 必須の間隔は、既知の自動サイズリストでのみ縮小できる。
        if (c.priority>=UILayoutPriorityRequired && !XEListUsesAutomaticSizing(XEContainingList(root))) continue;
        BOOL siblings=a!=b && a.superview && a.superview==b.superview;
        BOOL parent=a.superview==b || b.superview==a;
        NSLayoutAttribute x=c.firstAttribute,y=c.secondAttribute;
        BOOL gap=siblings && ((x==NSLayoutAttributeTop && y==NSLayoutAttributeBottom) || (x==NSLayoutAttributeBottom && y==NSLayoutAttributeTop));
        BOOL edge=parent && x==y && (x==NSLayoutAttributeTop || x==NSLayoutAttributeBottom);
        if (!gap && !edge) continue;
        // 本物の正の内部間隔だけを対象とし、重なりや固定高は作らない。
        BOOL positive=gap?(x==NSLayoutAttributeTop):(a.superview==b ? x==NSLayoutAttributeTop : x==NSLayoutAttributeBottom);
        if ((positive && c.constant<=0) || (!positive && c.constant>=0)) continue;
        NSArray *record=objc_getAssociatedObject(c,&XECompactConstraintKey);
        if (record && fabs(c.constant-[record[1] doubleValue])>0.01) { objc_setAssociatedObject(c,&XECompactConstraintKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC); record=nil; }
        CGFloat original=record?[record[0] doubleValue]:c.constant;
        if (fabs(original)<4 || fabs(original)>24) continue;
        CGFloat desired=copysign(MAX(2,fabs(original)*0.40),original);
        if (fabs(c.constant-desired)>0.01) {
            c.constant=desired;
            objc_setAssociatedObject(c,&XECompactConstraintKey,@[@(original),@(desired)],OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            [XECompactConstraints addObject:c]; XECompactMark(v);
        }
    }
}
static void XECompactRestoreConstraints(BOOL enabled) {
    for (NSLayoutConstraint *c in XECompactConstraints.allObjects) {
        UIView *v=[c.firstItem isKindOfClass:UIView.class]?c.firstItem:nil;
        if (enabled && c.active && XEPostAncestor(v) && !XEPostHasManyMedia(XEPostAncestor(v)) && !XENativeMediaBranch(v,XEPostAncestor(v)) && !([c.secondItem isKindOfClass:UIView.class] && XENativeMediaBranch(c.secondItem,XEPostAncestor(v)))) continue;
        NSArray *r=objc_getAssociatedObject(c,&XECompactConstraintKey);
        if (r && fabs(c.constant-[r[1] doubleValue])<0.01) { c.constant=[r[0] doubleValue]; if (v) XECompactMark(v); }
        objc_setAssociatedObject(c,&XECompactConstraintKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        [XECompactConstraints removeObject:c];
    }
}
// リスト全体の再測定を行ってよいのは、適用すべきコンパクト／タイポグラフィ
// 変更がある場合だけである（XEPostTypography と XETypographyIsCustom の判定と等価）。
static BOOL XECompactRelayoutActive(void) {
    if ([XEPrefs() boolForKey:XECompactKey]) return YES;
    NSInteger percent=[XEPrefs() integerForKey:XEFontKey];
    if (percent>=85 && percent<=125 && percent!=100) return YES;
    return ([[XEPrefs() stringForKey:XERegularFontKey] ?: @"" length]>0 ||
            [[XEPrefs() stringForKey:XEBoldFontKey] ?: @"" length]>0);
}
static void XECompactRelayout(void) {
    NSTimeInterval now=NSProcessInfo.processInfo.systemUptime;
    BOOL active=XECompactRelayoutActive();
    for (UIScrollView *list in XECompactDirtyLists.allObjects) {
        if (!list.window) { [XECompactDirtyLists removeObject:list]; continue; }
        if (list.tracking || list.dragging || list.decelerating) continue;
        XECompactSizingMode(list,[XEPrefs() boolForKey:XECompactKey]);
        if (!active) {
            // 既定状態（コンパクトオフ・文字サイズ100%・標準フォント）では、
            // 復元処理に伴うダーティ記録を破棄するだけにし、リスト全体の
            // レイアウト無効化や表示中セルの intrinsic size 無効化は行わない。
            // リスト全体の再測定は、X 本体にステータスビュー全体（投稿者
            // アバターを含む）の再レイアウトを促す引き金になり得るため、
            // 適用すべき変更が無い状態では一切起こさない。個別ビューの復元
            // 自体は XECompactMark の setNeedsLayout /
            // invalidateIntrinsicContentSize で効く。
            [XECompactDirtyLists removeObject:list];
            continue;
        }
        NSNumber *last=objc_getAssociatedObject(list,&XECompactResizeTimeKey);
        if (last && now-last.doubleValue<2.0) continue;
        if ([list isKindOfClass:UICollectionView.class]) {
            UICollectionView *cv=(UICollectionView *)list;
            if (cv.hasUncommittedUpdates) continue;
            [cv.collectionViewLayout invalidateLayout];
            for (UICollectionViewCell *cell in cv.visibleCells) { [cell.contentView invalidateIntrinsicContentSize]; [cell invalidateIntrinsicContentSize]; [cell setNeedsLayout]; }
        } else if ([list isKindOfClass:UITableView.class]) {
            UITableView *tv=(UITableView *)list;
            if (tv.hasUncommittedUpdates) continue;
            if (tv.rowHeight==UITableViewAutomaticDimension && tv.dataSource && tv.visibleCells.count) {
                for (UITableViewCell *cell in tv.visibleCells) {
                    [cell.contentView invalidateIntrinsicContentSize];
                    [cell invalidateIntrinsicContentSize];
                    [cell setNeedsLayout];
                }
                [UIView performWithoutAnimation:^{
                    [tv beginUpdates];
                    [tv endUpdates];
                }];
            } else {
                [tv setNeedsLayout];
            }
        }
        objc_setAssociatedObject(list,&XECompactResizeTimeKey,@(now),OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        [XECompactDirtyLists removeObject:list];
    }
}
static NSHashTable<UIView *> *XETimelineModified;
// 実効スケール、通常フォント、太字フォントが1つの表示選択を識別する。
static NSArray *XEPostTypography(BOOL compact) {
    NSInteger percent=[XEPrefs() integerForKey:XEFontKey];
    if (percent<85 || percent>125) percent=100;
    if (compact) percent=MAX(75,(NSInteger)lround(percent*0.90));
    return @[@(percent),[XEPrefs() stringForKey:XERegularFontKey] ?: @"",[XEPrefs() stringForKey:XEBoldFontKey] ?: @""];
}
static BOOL XETypographyIsCustom(NSArray *style) {
    return [style[0] integerValue]!=100 || [style[1] length] || [style[2] length];
}
static UIFont *XEPostFont(UIFont *font, NSArray *style) {
    CGFloat size=font.pointSize*[style[0] doubleValue]/100.0;
    UIFontDescriptorSymbolicTraits traits=font.fontDescriptor.symbolicTraits;
    NSString *name=style[(traits & UIFontDescriptorTraitBold)?2:1];
    UIFont *chosen=name.length?[UIFont fontWithName:name size:size]:nil;
    if (!chosen) return size==font.pointSize ? font : [font fontWithSize:size];
    if (traits & UIFontDescriptorTraitItalic) {
        UIFontDescriptor *italic=[chosen.fontDescriptor fontDescriptorWithSymbolicTraits:
            chosen.fontDescriptor.symbolicTraits | UIFontDescriptorTraitItalic];
        if (italic) chosen=[UIFont fontWithDescriptor:italic size:size];
    }
    return chosen;
}

static NSAttributedString *XEPostAttributedText(NSAttributedString *source, NSArray *style) {
    if (![source isKindOfClass:NSAttributedString.class] || !source.length ||
        source.length>12000 || !XETypographyIsCustom(style)) return source;
    NSMutableAttributedString *adjusted=[source mutableCopy];
    NSRange whole=NSMakeRange(0,source.length);
    __block BOOL changed=NO;
    [source enumerateAttribute:NSFontAttributeName inRange:whole options:0 usingBlock:^(id value, NSRange range, BOOL *stop) {
        if (![value isKindOfClass:UIFont.class]) return;
        UIFont *font=value;
        if (font.pointSize<8 || font.pointSize>44) return;
        UIFont *replacement=XEPostFont(font,style);
        if ([font isEqual:replacement]) return;
        [adjusted addAttribute:NSFontAttributeName value:replacement range:range];
        changed=YES;
    }];
    if (!changed) return source;
    CGFloat ratio=[style[0] doubleValue]/100.0;
    if (ratio!=1) {
        [source enumerateAttribute:NSParagraphStyleAttributeName inRange:whole options:0 usingBlock:^(id value, NSRange range, BOOL *stop) {
            if (![value isKindOfClass:NSParagraphStyle.class]) return;
            NSParagraphStyle *paragraph=value;
            if (paragraph.minimumLineHeight<=0 && paragraph.maximumLineHeight<=0 && paragraph.lineSpacing<=0) return;
            NSMutableParagraphStyle *scaled=[paragraph mutableCopy];
            scaled.minimumLineHeight*=ratio;
            scaled.maximumLineHeight*=ratio;
            scaled.lineSpacing*=ratio;
            [adjusted addAttribute:NSParagraphStyleAttributeName value:scaled range:range];
        }];
    }
    return adjusted.copy;
}

@protocol XEPostTextModelInit <NSObject>
- (instancetype)initWithAttributedString:(NSAttributedString *)string;
@end

@interface XEBodyFontRecord : NSObject
@property(nonatomic,strong) id original;
@property(nonatomic,strong) id applied;
@property(nonatomic,copy) NSArray *style;
@property(nonatomic,copy) NSAttributedString *source;
@end
@implementation XEBodyFontRecord
@end

static char XEBodyFontRecordKey, XELabelAttributedRecordKey;
static Class XEAttributedTextModelClass;
static SEL XEBodyTextModelSetter;
static void (*XEOrigBodyTextModel)(UIView *,SEL,id);
static NSHashTable<UIView *> *XEBodyFontViews;

static id XEBodyPresentationModel(id original, NSAttributedString *source, NSArray *style) {
    if (!XETypographyIsCustom(style)) return original;
    if (![source isKindOfClass:NSAttributedString.class]) return original;
    NSAttributedString *adjusted=XEPostAttributedText(source,style);
    if (adjusted==source) return original;
    // ビュー局所的なモデルを作成する。その文字、リンク、リッチテキスト範囲は保持される。
    id model=[(id<XEPostTextModelInit>)[XEAttributedTextModelClass alloc] initWithAttributedString:adjusted];
    return [model class]==XEAttributedTextModelClass ? model : original;
}

static void XEBodyRefreshTypography(UIView *view, NSArray *style) {
    XEBodyFontRecord *record=objc_getAssociatedObject(view,&XEBodyFontRecordKey);
    if (!record) return;
    if (!XETypographyIsCustom(style) && record.applied==record.original) {
        // 既定のタイポグラフィで、元モデルがそのまま適用されている記録は不要。
        // モデルの再設定や再レイアウトは行わず、記録だけを破棄する。
        objc_setAssociatedObject(view,&XEBodyFontRecordKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        [XEBodyFontViews removeObject:view];
        return;
    }
    if ([record.style isEqual:style]) return;
    id source=XEGet(record.original,@"attributedString");
    id model=XEBodyPresentationModel(record.original,source,style);
    record.style=style;
    record.source=[source isKindOfClass:NSAttributedString.class]?source:nil;
    if (model==record.applied) return;
    record.applied=model;
    XEOrigBodyTextModel(view,XEBodyTextModelSetter,model);
    XECompactMark(view);
}

static void XEBodySetTextModel(UIView *view, SEL selector, id model) {
    if (!NSThread.isMainThread) {
        XEOrigBodyTextModel(view,selector,model);
        return;
    }
    if (model && [model class]==XEAttributedTextModelClass) {
        UIView *post=XEPostAncestor(view);
        BOOL nativeMedia=!post || XEPostHasManyMedia(post);
        BOOL compact=!nativeMedia && [XEPrefs() boolForKey:XECompactKey];
        NSArray *style=nativeMedia?@[@100,@"",@""]:XEPostTypography(compact);
        if (!compact && !XETypographyIsCustom(style)) {
            // 既定のタイポグラフィ（文字サイズ100%・標準フォント・コンパクトオフ）では
            // 本文モデルに一切干渉しない。記録を作らず、属性文字列も読まず、元の
            // セッターへそのまま渡す。過去にカスタム状態で作られた記録が残っている
            // 場合だけ、適用済みモデルを元モデルへ戻してから記録を破棄する。
            // この経路では XECompactMark を呼ばず、再レイアウトの引き金を作らない。
            XEBodyFontRecord *previous=objc_getAssociatedObject(view,&XEBodyFontRecordKey);
            if (previous) {
                if (model==previous.applied) model=previous.original;
                objc_setAssociatedObject(view,&XEBodyFontRecordKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                [XEBodyFontViews removeObject:view];
            }
            XEOrigBodyTextModel(view,selector,model);
            return;
        }
        XEBodyFontRecord *previous=objc_getAssociatedObject(view,&XEBodyFontRecordKey);
        if (model==previous.applied) model=previous.original;
        id source=XEGet(model,@"attributedString");
        if (model==previous.original && [style isEqual:previous.style] &&
            ((source==nil && previous.source==nil) || [previous.source isEqual:source])) {
            XEOrigBodyTextModel(view,selector,previous.applied);
            return;
        }
        XEBodyFontRecord *record=[XEBodyFontRecord new];
        record.original=model;
        record.source=[source isKindOfClass:NSAttributedString.class]?source:nil;
        record.applied=XEBodyPresentationModel(model,record.source,style);
        record.style=style;
        objc_setAssociatedObject(view,&XEBodyFontRecordKey,record,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        if (!XEBodyFontViews) XEBodyFontViews=[NSHashTable weakObjectsHashTable];
        [XEBodyFontViews addObject:view];
        XEOrigBodyTextModel(view,selector,record.applied);
        if (record.applied!=model && view.window) XECompactMark(view);
        return;
    }
    objc_setAssociatedObject(view,&XEBodyFontRecordKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    [XEBodyFontViews removeObject:view];
    XEOrigBodyTextModel(view,selector,model);
}

static void XEInstallBodyTypography(void) {
    if (XEOrigBodyTextModel) return;
    Class body=NSClassFromString(@"TTAStatusBodyAttributedTextView");
    Class model=NSClassFromString(@"TFNAttributedTextModel");
    SEL setter=NSSelectorFromString(@"setTextModel:");
    SEL constructor=@selector(initWithAttributedString:);
    if (!body || !XEHasObjectReturn(model,constructor,3) ||
        !XEHasObjectReturn(model,NSSelectorFromString(@"attributedString"),2)) return;
    if (!XEArgumentMatches(class_getInstanceMethod(model,constructor),2,"@")) return;
    Method method=class_getInstanceMethod(body,setter);
    if (!method || method_getNumberOfArguments(method)!=3 || !XEArgumentMatches(method,2,"@")) return;
    char type[16]={0};
    method_getReturnType(method,type,sizeof(type));
    if (strcmp(type,"v")!=0) return;
    XEAttributedTextModelClass=model;
    XEBodyTextModelSetter=setter;
    XEOrigBodyTextModel=(__typeof__(XEOrigBodyTextModel))XEReplace(body,setter,(IMP)XEBodySetTextModel);
    XENativeBodyHook=XEOrigBodyTextModel!=NULL;
}

static BOOL XEStyleAttributedLabel(UILabel *label, NSArray *style) {
    NSAttributedString *current=label.attributedText;
    NSArray *record=objc_getAssociatedObject(label,&XELabelAttributedRecordKey);
    if (record && ![current isEqualToAttributedString:record[1]]) {
        objc_setAssociatedObject(label,&XELabelAttributedRecordKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        record=nil;
    }
    if (record && [record[2] isEqual:style]) return YES;
    NSAttributedString *source=record?record[0]:current;
    NSAttributedString *updated=XEPostAttributedText(source,style);
    if (!record && source==updated) return NO;
    if (![updated isEqualToAttributedString:current]) {
        label.attributedText=updated;
        XECompactMark(label);
    }
    if (updated==source) {
        objc_setAssociatedObject(label,&XELabelAttributedRecordKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    } else if (label.attributedText) {
        objc_setAssociatedObject(label,&XELabelAttributedRecordKey,@[source.copy,label.attributedText.copy,style],OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        [XETimelineModified addObject:label];
    }
    return YES;
}

static void XEStylePostLabel(UILabel *label, NSArray *style) {
    for (UIView *parent=label.superview;parent;parent=parent.superview) {
        XEBodyFontRecord *body=objc_getAssociatedObject(parent,&XEBodyFontRecordKey);
        if (body.applied!=body.original) {
            style=@[@100,@"",@""];
            break;
        }
        if (XEIsPostView(parent)) break;
    }
    XETextRecord *record=objc_getAssociatedObject(label,&XETextRecordKey);
    if (record && ![label.font isEqual:record.applied]) {
        objc_setAssociatedObject(label,&XETextRecordKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        record=nil;
    }
    if (XEStyleAttributedLabel(label,style)) {
        if (record) objc_setAssociatedObject(label,&XETextRecordKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        return;
    }
    if (!XETypographyIsCustom(style)) {
        if (record) {
            label.font=record.original;
            objc_setAssociatedObject(label,&XETextRecordKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            XECompactMark(label);
        }
        return;
    }
    UIFont *original=record?record.original:label.font;
    if (original.pointSize<8 || original.pointSize>44 || !label.text.length) return;
    UIFont *font=XEPostFont(original,style);
    if ([label.font isEqual:font]) return;
    if (!record) {
        record=[XETextRecord new];
        record.original=original;
        objc_setAssociatedObject(label,&XETextRecordKey,record,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    record.applied=font;
    label.font=font;
    [XETimelineModified addObject:label];
    XECompactMark(label);
}

static void XETimelineAdjustView(UIView *v, BOOL compact, NSArray *style) {
    if ([v isKindOfClass:UILabel.class] && ![v.superview isKindOfClass:UIButton.class]) {
        XEStylePostLabel((UILabel *)v,style);
    }
    NSArray *m=objc_getAssociatedObject(v,&XEMarginRecordKey);
    UIEdgeInsets current=v.layoutMargins;
    if (m && !UIEdgeInsetsEqualToEdgeInsets(current,[m[1] UIEdgeInsetsValue])) { objc_setAssociatedObject(v,&XEMarginRecordKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC); m=nil; }
    if (!compact) { if (m) { v.layoutMargins=[m[0] UIEdgeInsetsValue]; objc_setAssociatedObject(v,&XEMarginRecordKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC); XECompactMark(v); } }
    else if ([v isKindOfClass:UITableViewCell.class] || [v isKindOfClass:UIStackView.class] || [NSStringFromClass(v.class) isEqual:@"T1StandardStatusView"]) {
        UIEdgeInsets original=m?[m[0] UIEdgeInsetsValue]:current, desired=original;
        desired.top=MIN(original.top,MAX(2,original.top*0.40)); desired.bottom=MIN(original.bottom,MAX(2,original.bottom*0.40));
        if (!UIEdgeInsetsEqualToEdgeInsets(current,desired)) { v.layoutMargins=desired; XECompactMark(v); }
        objc_setAssociatedObject(v,&XEMarginRecordKey,@[[NSValue valueWithUIEdgeInsets:original],[NSValue valueWithUIEdgeInsets:desired]],OBJC_ASSOCIATION_RETAIN_NONATOMIC); [XETimelineModified addObject:v];
    }
    if ([v isKindOfClass:UIStackView.class]) {
        UIStackView *stack=(UIStackView *)v; NSArray *r=objc_getAssociatedObject(v,&XEStackRecordKey);
        if (r && fabs(stack.spacing-[r[1] doubleValue])>0.01) { objc_setAssociatedObject(v,&XEStackRecordKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC); r=nil; }
        if (!compact) { if (r) { stack.spacing=[r[0] doubleValue]; objc_setAssociatedObject(v,&XEStackRecordKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC); XECompactMark(v); } }
        else if (stack.axis==UILayoutConstraintAxisVertical && stack.spacing>2 && stack.spacing<=32) { CGFloat original=r?[r[0] doubleValue]:stack.spacing, desired=MAX(2,original*0.40); if (fabs(stack.spacing-desired)>0.01) { stack.spacing=desired; XECompactMark(v); } objc_setAssociatedObject(v,&XEStackRecordKey,@[@(original),@(desired)],OBJC_ASSOCIATION_RETAIN_NONATOMIC); [XETimelineModified addObject:v]; }
    }
}
static BOOL XEVisibleView(UIView *v, UIView *root) {
    if ((!v.window && ![v isKindOfClass:UIWindow.class]) || v.bounds.size.width<=0 || v.bounds.size.height<=0) return NO;
    for (UIView *p=v;p;p=p.superview) { if (p.hidden || p.alpha<0.05) return NO; if (p==root) break; }
    return CGRectIntersectsRect([v convertRect:v.bounds toView:root],root.bounds);
}
static NSArray<UIView *> *XEViewTree(UIView *root, NSUInteger limit) {
    if (!root) return @[];
    NSMutableArray<UIView *> *queue=[NSMutableArray arrayWithObject:root];
    for (NSUInteger i=0;i<queue.count && i<limit;i++) { UIView *v=queue[i]; if (!v.hidden && v.alpha>=0.05) for (UIView *child in v.subviews) { if (queue.count>=limit) break; [queue addObject:child]; } }
    return queue;
}
static UIView *XEFeatureScanRoot(UIWindow *window);
static NSArray<UIView *> *XEFeatureVisibleTree(UIView *root, NSUInteger limit);
static void XEApplyHomePreferences(UIWindow *window, BOOL compact, NSArray *style) {
    UIView *surface=XEFeatureScanRoot(window);
    NSArray *tree=XEFeatureVisibleTree(surface,3800);
    NSMutableArray<UIView *> *roots=[NSMutableArray array];
    for (UIView *v in tree) {
        if (!XEVisibleView(v,window)) continue;
        if (XEIsPostView(v)) [roots addObject:v];
        if (XENativeBodyHook && XEInstanceOfNamedClass(v,@"TTAStatusBodyAttributedTextView")) {
            XEBodyFontRecord *record=objc_getAssociatedObject(v,&XEBodyFontRecordKey);
            if (!record) {
                id model=XEGet(v,@"textModel");
                if (model && [model class]==XEAttributedTextModelClass)
                    XEBodySetTextModel(v,XEBodyTextModelSetter,model);
            }
        }
    }
    // ポストのスタイル適用は特定したネイティブステータスビューに限定し、プロフィール写真やメニューには適用しない。
    if (!XETimelineModified) XETimelineModified=[NSHashTable weakObjectsHashTable];
    if (compact) {
        NSMutableSet *sizedCells=[NSMutableSet set];
        for (UIView *root in roots) {
            UIView *cell=root;
            while (cell && ![cell isKindOfClass:UITableViewCell.class] && ![cell isKindOfClass:UICollectionViewCell.class]) cell=cell.superview;
            if (cell && ![sizedCells containsObject:cell]) { [sizedCells addObject:cell]; UIScrollView *list=XEContainingList(cell); if (list && !list.tracking && !list.dragging && !list.decelerating) XECompactSizingMode(list,YES); }
        }
    }
    NSMutableSet *visited=[NSMutableSet set];
    for (UIView *root in roots) for (UIView *v in XEViewTree(root,400)) if (![visited containsObject:v]) {
        [visited addObject:v];
        if (XEPostHasManyMedia(root) || XENativeMediaBranch(v,root)) continue;
        XETimelineAdjustView(v,compact,style);
        if (compact) XECompactAdjustConstraints(v);
    }
}
@interface XERefreshFeedback : NSObject
@property(nonatomic,strong) AVAudioPlayer *player;
@property(nonatomic) NSTimeInterval lastPlayed;
- (void)refresh:(UIView *)sender;
@end
@implementation XERefreshFeedback
- (void)refresh:(UIView *)sender {
    if (![XEPrefs() boolForKey:XERefreshSoundKey] || !sender.window || UIApplication.sharedApplication.applicationState!=UIApplicationStateActive) return;
    NSTimeInterval now=NSProcessInfo.processInfo.systemUptime;
    if (self.lastPlayed>0 && now-self.lastPlayed<0.25) return;
    // 短いオリジナル PCM トーン。オーディオセッションの再設定やバックグラウンド再生はしない。
    const uint32_t rate=16000, count=1600, bytes=count*2;
    uint8_t header[44]={ 'R','I','F','F',0,0,0,0,'W','A','V','E','f','m','t',' ',16,0,0,0,1,0,1,0,0,0,0,0,0,0,0,0,2,0,16,0,'d','a','t','a',0,0,0,0 };
    uint32_t values[]={36+bytes,rate,rate*2,bytes};
    int offsets[]={4,24,28,40};
    for (int i=0;i<4;i++) for (int j=0;j<4;j++) header[offsets[i]+j]=(uint8_t)(values[i]>>(8*j));
    NSMutableData *data=[NSMutableData dataWithBytes:header length:sizeof(header)];
    for (uint32_t i=0;i<count;i++) {
        double envelope=sin(M_PI*(double)i/(count-1));
        int16_t sample=(int16_t)(2800*envelope*sin(2*M_PI*880*i/rate));
        uint16_t bits=(uint16_t)sample; uint8_t pair[]={(uint8_t)(bits&255),(uint8_t)(bits>>8)};
        [data appendBytes:pair length:2];
    }
    self.player=[[AVAudioPlayer alloc] initWithData:data error:nil];
    if ([self.player play]) self.lastPlayed=now;
}
@end
static XERefreshFeedback *XEFeedback;

static void (*XEOrigRefreshStatus)(UIView *,SEL,unsigned long long,BOOL);
static NSArray *(*XEOrigInlineActionClasses)(id,SEL,id,NSUInteger,NSUInteger,id);
static BOOL (*XEOrigSpacesHeader)(id,SEL), (*XEOrigSpacesAccessoryHidden)(id,SEL), (*XEOrigProfileOffer)(id,SEL);

static void XENativeRefreshStatus(UIView *control, SEL cmd, unsigned long long status, BOOL fromScrolling) {
    // NeoFreeBird v7.4.0 はスクロール由来のステータス1を手動更新の開始として印付ける。
    BOOL sound=NSThread.isMainThread && fromScrolling && status==1 &&
        control.window && [XEPrefs() boolForKey:XERefreshSoundKey] && !XEBool(control,@"loading");
    XEOrigRefreshStatus(control,cmd,status,fromScrolling);
    if (!sound) return;
    if (!XEFeedback) XEFeedback=[XERefreshFeedback new];
    [XEFeedback refresh:control];
}

static NSArray *XEInlineActionClasses(id owner, SEL cmd, id model, NSUInteger options, NSUInteger displayType, id account) {
    NSArray *original=XEOrigInlineActionClasses(owner,cmd,model,options,displayType,account);
    if (![original isKindOfClass:NSArray.class]) return original;
    NSMutableArray *filtered=nil;
    NSArray<NSString *> *classes=@[@"TTAStatusInlineAnalyticsButton",@"TTAStatusInlineBookmarkButton",@"TTAStatusInlineDownvoteButton"];
    NSArray<NSString *> *keys=@[XEHideViewsKey,XEHideBookmarkKey,XEHideDownvoteKey];
    for (NSUInteger i=0;i<classes.count;i++) {
        if (![XEPrefs() boolForKey:keys[i]]) continue;
        Class button=NSClassFromString(classes[i]);
        if (!button || ![original containsObject:button]) continue;
        if (!filtered) filtered=[original mutableCopy];
        [filtered removeObject:button];
    }
    return filtered ? filtered.copy : original;
}

static BOOL XESpacesHeader(id owner, SEL cmd) {
    return XEOrigSpacesHeader(owner,cmd) && ![XEPrefs() boolForKey:XEHideSpacesKey];
}
static BOOL XESpacesAccessoryHidden(id owner, SEL cmd) {
    return XEOrigSpacesAccessoryHidden(owner,cmd) || [XEPrefs() boolForKey:XEHideSpacesKey];
}
static BOOL XEProfileOffer(id owner, SEL cmd) {
    return XEOrigProfileOffer(owner,cmd) && ![XEPrefs() boolForKey:XEHidePremiumOfferKey];
}
static void XEInstallNativePresentation(void) {
    Class cls=NSClassFromString(@"TFNPullToRefreshControl");
    SEL selector=NSSelectorFromString(@"_setStatus:fromScrolling:");
    Method method=cls?class_getInstanceMethod(cls,selector):NULL;
    if (!XEOrigRefreshStatus && XEHasBoolGetter(cls,NSSelectorFromString(@"loading")) &&
        method && method_getNumberOfArguments(method)==4) {
        char returnType[16]={0};
        method_getReturnType(method,returnType,sizeof(returnType));
        if (strcmp(returnType,"v")==0 && XEArgumentMatches(method,2,"Q") && XEArgumentMatches(method,3,"Bc")) {
            XEOrigRefreshStatus=(__typeof__(XEOrigRefreshStatus))XEReplace(cls,selector,(IMP)XENativeRefreshStatus);
        }
    }
    cls=NSClassFromString(@"TTAStatusInlineActionsView");
    Class meta=cls?object_getClass(cls):Nil;
    selector=NSSelectorFromString(@"_t1_inlineActionViewClassesForViewModel:options:displayType:account:");
    if (!XEOrigInlineActionClasses && XEHasObjectReturn(meta,selector,6)) {
        method=class_getInstanceMethod(meta,selector);
        if (XEArgumentMatches(method,2,"@") && XEArgumentMatches(method,3,"QL") &&
            XEArgumentMatches(method,4,"QL") && XEArgumentMatches(method,5,"@")) {
            XEOrigInlineActionClasses=(__typeof__(XEOrigInlineActionClasses))XEReplace(meta,selector,(IMP)XEInlineActionClasses);
        }
    }
    cls=NSClassFromString(@"T1FleetLineHeaderController");
    selector=NSSelectorFromString(@"_t1_shouldShowFleetLine");
    if (!XEOrigSpacesHeader && XEHasBoolGetter(cls,selector)) {
        XEOrigSpacesHeader=(__typeof__(XEOrigSpacesHeader))XEReplace(cls,selector,(IMP)XESpacesHeader);
    }
    cls=NSClassFromString(@"_TtC14T1TwitterSwift28FleetLineAccessoryController");
    selector=NSSelectorFromString(@"isHidden");
    if (!XEOrigSpacesAccessoryHidden && XEHasBoolGetter(cls,selector)) {
        XEOrigSpacesAccessoryHidden=(__typeof__(XEOrigSpacesAccessoryHidden))XEReplace(cls,selector,(IMP)XESpacesAccessoryHidden);
    }
    cls=NSClassFromString(@"T1ProfileSummaryView");
    selector=NSSelectorFromString(@"shouldShowGetVerifiedButton");
    if (!XEOrigProfileOffer && XEHasBoolGetter(cls,selector)) {
        XEOrigProfileOffer=(__typeof__(XEOrigProfileOffer))XEReplace(cls,selector,(IMP)XEProfileOffer);
    }
    // Media attachment visibility is entirely native.

}

// 表示範囲に限定したスキャン。表示されたネイティブコントローラが設定オーバーレイとは限らない。
static UIView *XEFeatureScanRoot(UIWindow *window) {
    if (!window || window.hidden || window.windowLevel!=UIWindowLevelNormal || !window.rootViewController) return nil;
    UIViewController *top=window.rootViewController;
    BOOL presented=NO;
    for (NSUInteger i=0;i<16 && top.presentedViewController;i++) {
        UIViewController *next=top.presentedViewController;
        if (next.isBeingDismissed || next.isBeingPresented) return nil;
        top=next; presented=YES;
    }
    UIViewController *content=top;
    if ([top isKindOfClass:UINavigationController.class]) content=((UINavigationController *)top).topViewController;
    if (top.presentedViewController || [top isKindOfClass:UIAlertController.class] || [content isKindOfClass:XESettingsController.class] ||
        [content isKindOfClass:XEStandardPlayer.class] || [content isKindOfClass:SFSafariViewController.class] ||
        [top isKindOfClass:UIActivityViewController.class] ||
        [top isKindOfClass:UIDocumentPickerViewController.class]) return nil;
    if (!presented) return window.rootViewController.viewIfLoaded.window==window ? window : nil;
    UIView *view=top.viewIfLoaded;
    return view.window==window ? view : nil;
}
static NSArray<UIView *> *XEFeatureVisibleTree(UIView *root, NSUInteger limit) {
    if (!root || !limit) return @[];
    NSMutableArray<UIView *> *pending=[NSMutableArray arrayWithObject:root];
    NSMutableArray<UIView *> *result=[NSMutableArray array];
    for (NSUInteger i=0;i<limit && pending.count;i++) {
        UIView *view=pending.lastObject; [pending removeLastObject];
        if (view.hidden || view.alpha<0.05 || (view!=root && !view.window)) continue;
        if (XEVisibleView(view,root)) [result addObject:view];
        else if (view.clipsToBounds) continue;
        for (UIView *child in view.subviews.reverseObjectEnumerator) [pending addObject:child];
    }
    return result;
}
static NSMapTable<UIView *, NSArray *> *XEHiddenControls;
static NSMapTable<UIScrollView *, NSNumber *> *XEIndicatorLists;
static NSString *XEControlPreference(UIView *view) {
    if (XEInstanceOfNamedClass(view,@"T1StandardStatusAskGrokButtonView")) return XEHideGrokKey;
    NSString *identifier=view.accessibilityIdentifier;
    if ([identifier isEqualToString:@"T1UserRecommendationsViewController"]) return XEHideSuggestionsKey;
    if ([identifier isEqualToString:@"T1TwitterSwift.TrendsSidebarViewController"]) return XEHideTrendsKey;
    if (XEInstanceOfNamedClass(view,@"TFNFloatingActionButton")) return XEHideComposeKey;
    if (!XEPostAncestor(view)) return nil;
    if (XEInstanceOfNamedClass(view,@"TTAStatusInlineAnalyticsButton")) return XEHideViewsKey;
    if (XEInstanceOfNamedClass(view,@"TTAStatusInlineBookmarkButton")) return XEHideBookmarkKey;
    if (XEInstanceOfNamedClass(view,@"TTAStatusInlineDownvoteButton")) return XEHideDownvoteKey;
    return nil;
}
static NSHashTable<UIRefreshControl *> *XEObservedPortRefreshControls;
static void XEConvenienceTick(void) {
    BOOL refreshSound=[XEPrefs() boolForKey:XERefreshSoundKey];
    if (!refreshSound) {
        for (UIRefreshControl *control in XEObservedPortRefreshControls.allObjects)
            [control removeTarget:XEFeedback action:@selector(refresh:) forControlEvents:UIControlEventValueChanged];
        [XEObservedPortRefreshControls removeAllObjects];
    }
    if (!XEHiddenControls) XEHiddenControls=[NSMapTable weakToStrongObjectsMapTable];
    if (!XEIndicatorLists) XEIndicatorLists=[NSMapTable weakToStrongObjectsMapTable];
    for (UIView *view in XEHiddenControls.keyEnumerator.allObjects) {
        NSArray *record=[XEHiddenControls objectForKey:view];
        NSString *key=XEControlPreference(view);
        if (!key || ![XEPrefs() boolForKey:key]) {
            if (view.alpha==0) view.alpha=[record[0] doubleValue];
            if (!view.userInteractionEnabled) view.userInteractionEnabled=[record[1] boolValue];
            if (view.accessibilityElementsHidden) view.accessibilityElementsHidden=[record[2] boolValue];
            [XEHiddenControls removeObjectForKey:view];
        }
    }
    BOOL show=[XEPrefs() boolForKey:XEIndicatorKey];
    if (!show) for (UIScrollView *list in XEIndicatorLists.keyEnumerator.allObjects) {
        if (list.showsVerticalScrollIndicator) list.showsVerticalScrollIndicator=[[XEIndicatorLists objectForKey:list] boolValue];
        [XEIndicatorLists removeObjectForKey:list];
    }
    BOOL scan=show || refreshSound;
    for (NSString *key in @[XEHideViewsKey,XEHideBookmarkKey,XEHideDownvoteKey,XEHideComposeKey,
                             XEHideGrokKey,XEHideSuggestionsKey,XEHideTrendsKey])
        scan=scan || [XEPrefs() boolForKey:key];
    if (!scan) return;
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (![scene isKindOfClass:UIWindowScene.class] || scene.activationState!=UISceneActivationStateForegroundActive) continue;
        for (UIWindow *window in ((UIWindowScene *)scene).windows) {
            UIView *surface=XEFeatureScanRoot(window); if (!surface) continue;
            for (UIView *view in XEFeatureVisibleTree(surface,3800)) {
                NSString *key=XEControlPreference(view);
                if (key && [XEPrefs() boolForKey:key] && !view.hidden) {
                    if (![XEHiddenControls objectForKey:view] && view.alpha>0.05)
                        [XEHiddenControls setObject:@[@(view.alpha),@(view.userInteractionEnabled),@(view.accessibilityElementsHidden)] forKey:view];
                    if ([XEHiddenControls objectForKey:view]) {
                        view.alpha=0; view.userInteractionEnabled=NO; view.accessibilityElementsHidden=YES;
                    }
                }
                if (refreshSound && [view isKindOfClass:UIScrollView.class]) {
                    UIRefreshControl *control=((UIScrollView *)view).refreshControl;
                    if (control && ![XEObservedPortRefreshControls containsObject:control]) {
                        if (!XEFeedback) XEFeedback=[XERefreshFeedback new];
                        if (!XEObservedPortRefreshControls) XEObservedPortRefreshControls=[NSHashTable weakObjectsHashTable];
                        [control addTarget:XEFeedback action:@selector(refresh:) forControlEvents:UIControlEventValueChanged];
                        [XEObservedPortRefreshControls addObject:control];
                    }
                }
                if (show && XEIsPostView(view)) {
                    UIScrollView *list=XEContainingList(view);
                    if (list && !list.showsVerticalScrollIndicator) {
                        if (![XEIndicatorLists objectForKey:list]) [XEIndicatorLists setObject:@NO forKey:list];
                        list.showsVerticalScrollIndicator=YES;
                    }
                }
            }
        }
    }
}
// Apply absolute geometry after native post layout; never compound transforms.
static char XEAvatarBusyKey, XEAvatarAppliedSizeKey;
static NSMapTable<UIView *, NSArray *> *XEAvatarGeometry;
static BOOL XEAvatarRectEqual(CGRect a, CGRect b) {
    return fabs(a.origin.x-b.origin.x)<0.25 && fabs(a.origin.y-b.origin.y)<0.25 && fabs(a.size.width-b.size.width)<0.25 && fabs(a.size.height-b.size.height)<0.25;
}
static CGRect XEAvatarNativeFrame(UIView *v) {
    NSArray *r=[XEAvatarGeometry objectForKey:v];
    return r && XEAvatarRectEqual(v.frame,[r[1] CGRectValue]) ? [r[0] CGRectValue] : v.frame;
}
static void XEAvatarSetFrame(UIView *v, CGRect native, CGRect target) {
    if (!CGAffineTransformIsIdentity(v.transform)) return;
    if (!XEAvatarGeometry) XEAvatarGeometry=[NSMapTable weakToStrongObjectsMapTable];
    if (!XEAvatarRectEqual(v.frame,target)) [UIView performWithoutAnimation:^{ v.frame=target; }];
    [XEAvatarGeometry setObject:@[[NSValue valueWithCGRect:native],[NSValue valueWithCGRect:target]] forKey:v];
}
static void XEAvatarRestorePost(UIView *post) {
    for (UIView *v in XEAvatarGeometry.keyEnumerator.allObjects) {
        if (XEPostAncestor(v)!=post) continue;
        NSArray *r=[XEAvatarGeometry objectForKey:v];
        if (r && XEAvatarRectEqual(v.frame,[r[1] CGRectValue])) [UIView performWithoutAnimation:^{ v.frame=[r[0] CGRectValue]; }];
        [XEAvatarGeometry removeObjectForKey:v];
    }
}
static void XEAvatarApplyPost(UIView *post) {
    if (!post.window || !XEAvatarEnabled() || XEPostHasManyMedia(post)) return;
    UIView *avatar=nil; CGRect native=CGRectZero;
    for (UIView *v in XEFeatureVisibleTree(post,500)) {
        if (v==post || XEPostAncestor(v)!=post || !CGAffineTransformIsIdentity(v.transform)) continue;
        NSString *name=NSStringFromClass(v.class).lowercaseString;
        if (![name containsString:@"avatar"] && ![name containsString:@"profileimage"]) continue;
        CGRect f=XEAvatarNativeFrame(v); CGFloat w=f.size.width,h=f.size.height;
        if (w<35 || w>90 || fabs(w-h)>3) continue;
        BOOL nested=NO;
        for (UIView *q=v.superview;q && q!=post;q=q.superview) {
            NSString *n=NSStringFromClass(q.class).lowercaseString;
            if ([n containsString:@"quote"] || [n containsString:@"avatar"] || [n containsString:@"profileimage"]) { nested=YES; break; }
        }
        CGRect r=[v.superview convertRect:f toView:post];
        if (nested || CGRectGetMinX(r)>post.bounds.size.width*0.30 || CGRectGetMinY(r)>85) continue;
        avatar=v; native=f; break;
    }
    if (!avatar) return;
    CGFloat size=XEAvatarSize(), delta=size-native.size.width;
    if (fabs(delta)<0.25 && fabs(size-native.size.height)<0.25) return;
    // Keep the leading edge fixed and reclaim the avatar column when a distinct content sibling exists.
    UIView *column=avatar, *content=nil;
    for (UIView *p=avatar.superview;p && p!=post.superview;p=p.superview) {
        CGRect a=XEAvatarNativeFrame(column);
        if (a.size.width>native.size.width+32) break;
        for (UIView *s in p.subviews) {
            if (s==column || s.hidden || !CGAffineTransformIsIdentity(s.transform)) continue;
            CGRect f=XEAvatarNativeFrame(s);
            CGFloat gap=CGRectGetMinX(f)-CGRectGetMaxX(a);
            if (gap>=-2 && gap<=40 && f.size.width>=100 && CGRectGetMinY(f)<=CGRectGetMaxY(a)+16 && CGRectGetMaxY(f)>=CGRectGetMinY(a)) { content=s; break; }
        }
        if (content || p==post) break;
        column=p;
    }
    BOOL mediaContent=NO;
    if (content) for (UIView *child in XEViewTree(content,400)) {
        if (XENativeMediaBranch(child,post)) { mediaContent=YES; break; }
    }
    if (content && !mediaContent) {
        CGRect f=XEAvatarNativeFrame(content), t=f;
        CGRect c=XEAvatarNativeFrame(column);
        CGFloat gap=CGRectGetMinX(f)-CGRectGetMaxX(c);
        CGFloat shift=delta+MIN(0,8-gap);
        t.origin.x+=shift; t.size.width-=shift;
        if (t.size.width>=80 && t.origin.x>=0) {
            if (column!=avatar) { CGRect ct=c; ct.size.width=MAX(size,c.size.width+delta); XEAvatarSetFrame(column,c,ct); }
            XEAvatarSetFrame(content,f,t);
        }
    }
    CGRect target=native; target.size=CGSizeMake(size,size);
    XEAvatarSetFrame(avatar,native,target);
    static NSString *last=nil;
    NSString *report=[NSString stringWithFormat:@"%@ %.1f -> %.1f / content %@",NSStringFromClass(avatar.class),native.size.width,size,content?NSStringFromClass(content.class):@"not matched"];
    if (![last isEqualToString:report]) { last=report; NSLog(@"[XEnhanced.Avatar] %@",report); }
}
static void XERefreshEmptyAttribution(UIView *v);
static void XEAvatarWatchPost(UIView *post) {
    static NSMutableSet *classes;
    if (!classes) classes=[NSMutableSet new];
    Class cls=object_getClass(post); NSString *name=NSStringFromClass(cls);
    if ([classes containsObject:name] || [name hasPrefix:@"UI"] || [name hasPrefix:@"_UI"]) return;
    SEL sel=@selector(layoutSubviews); Method m=class_getInstanceMethod(cls,sel);
    if (!m) return;
    IMP old=method_getImplementation(m);
    IMP replacement=imp_implementationWithBlock(^(UIView *v) {
        BOOL busy=[objc_getAssociatedObject(v,&XEAvatarBusyKey) boolValue];
        if (busy || (!XEAvatarEnabled() && !objc_getAssociatedObject(v,&XEAvatarAppliedSizeKey))) {
            ((void(*)(id,SEL))old)(v,sel); return;
        }
        objc_setAssociatedObject(v,&XEAvatarBusyKey,@YES,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        XEAvatarRestorePost(v);
        ((void(*)(id,SEL))old)(v,sel);
        XEAvatarApplyPost(v);

        objc_setAssociatedObject(v,&XEAvatarAppliedSizeKey,XEAvatarEnabled()?@(XEAvatarSize()):nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        objc_setAssociatedObject(v,&XEAvatarBusyKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    });
    if (!class_addMethod(cls,sel,replacement,method_getTypeEncoding(m))) method_setImplementation(class_getInstanceMethod(cls,sel),replacement);
    [classes addObject:name];
}
static char XEEmptyAttributionKey;
static NSHashTable<UIView *> *XEEmptyAttributionLabels;
static NSString *XEAttributionStringValue(id value, NSUInteger depth) {
    if ([value isKindOfClass:NSString.class]) return value;
    if ([value isKindOfClass:NSAttributedString.class]) return [value string];
    if (!value || !depth || [value isKindOfClass:UIView.class]) return nil;
    for (NSString *key in @[@"string", @"attributedString", @"attributedText", @"text", @"plainText"]) {
        id next=XEGet(value,key);
        if (!next || next==value) continue;
        NSString *text=XEAttributionStringValue(next,depth-1);
        if (text.length) return text;
    }
    return nil;
}
static BOOL XEIsMediaMetadataComponent(UIView *v) {
    NSString *name=NSStringFromClass(v.class).lowercaseString;
    return [name containsString:@"statusmediametadataview"] ||
        [name containsString:@"mediaattachmentattribution"] ||
        [name containsString:@"mediaattachmenthashtagvideoattribution"] ||
        [name containsString:@"mediaattributionpill"] ||
        [name containsString:@"videoattribution"] ||
        [name containsString:@"foundmediaitemattribution"];
}
static id XEAttributionObjectIvar(id object, NSString *name) {
    // Do not interpret Swift value types, raw pointers or scalar ivars as objects.
    Ivar ivar=object ? class_getInstanceVariable(object_getClass(object),name.UTF8String) : NULL;
    const char *encoding=ivar ? ivar_getTypeEncoding(ivar) : NULL;
    if (!encoding || encoding[0]!='@') return nil;
    return object_getIvar(object,ivar);
}
static NSString *XEAttributionText(UIView *v) {
    BOOL metadata=XEIsMediaMetadataComponent(v);
    NSArray *keys=metadata ? @[@"metadataText", @"attributionText", @"attributionString", @"attributionAccessibilityText", @"attributedText", @"text", @"attributedString"] : @[@"attributedText", @"text", @"attributedString", @"attributionText", @"attributionString"];
    for (NSString *key in keys) {
        NSString *string=XEAttributionStringValue(XEGet(v,key),2);
        if (string.length) return string;
        if (metadata) {
            string=XEAttributionStringValue(XEAttributionObjectIvar(v,key),2);
            if (!string.length) string=XEAttributionStringValue(XEAttributionObjectIvar(v,[@"_" stringByAppendingString:key]),2);
            if (string.length) return string;
        }
    }
    if ([v.layer isKindOfClass:CATextLayer.class]) {
        NSString *text=XEAttributionStringValue(((CATextLayer *)v.layer).string,1);
        if (text.length) return text;
    }
    NSString *name=NSStringFromClass(v.class).lowercaseString;
    if (metadata || [name containsString:@"attribution"] || [name containsString:@"credit"] ||
        [name containsString:@"label"] || [name containsString:@"textview"]) {
        return [v.accessibilityLabel isKindOfClass:NSString.class] ? v.accessibilityLabel : @"";
    }
    return @"";
}
static NSString *XEAttributionNormalized(NSString *text) {
    NSMutableCharacterSet *spacing=[NSCharacterSet.whitespaceAndNewlineCharacterSet mutableCopy];
    [spacing addCharactersInString:@"\u200B\u200E\u200F\u2060\uFEFF"];
    return [[(text ?: @"") componentsSeparatedByCharactersInSet:spacing] componentsJoinedByString:@""];
}
static BOOL XEAttributionPlaceholder(NSString *text) {
    return [@[@"・",@"·",@"•",@"⋅",@".",@"．",@"∙",@"‧",@"投稿者:",@"投稿者：",@"・投稿者:",@"・投稿者：",@"·投稿者:",@"·投稿者：",@"•投稿者:",@"•投稿者：",@"·From:",@"•From:",@"From:"] containsObject:text];
}
static UIView *XEMediaAttributionAncestor(UIView *v, UIView *post) {
    for (UIView *p=v;p && p!=post;p=p.superview) {
        if (XEIsMediaMetadataComponent(p)) return p;
        if ([p isKindOfClass:UIScrollView.class]) break;
    }
    return nil;
}
static NSArray<UIView *> *XEAttributionScopeTree(UIView *root, NSUInteger limit) {
    if (!root) return @[];
    NSMutableArray<UIView *> *queue=[NSMutableArray arrayWithObject:root];
    for (NSUInteger i=0;i<queue.count && i<limit;i++) {
        for (UIView *child in queue[i].subviews) {
            if (queue.count>=limit) break;
            [queue addObject:child];
        }
    }
    return queue;
}
static BOOL XEAttributionHasRealText(UIView *container, UIView *candidate) {
    // Include previously hidden text when a native cell is reused. A real
    // author or source must restore the view instead of remaining hidden.
    for (UIView *child in XEAttributionScopeTree(container,120)) {
        if (child==candidate) continue;
        NSString *text=XEAttributionNormalized(XEAttributionText(child));
        if (text.length && !XEAttributionPlaceholder(text)) return YES;
    }
    return NO;
}
static void XERefreshEmptyAttribution(UIView *v) {
    // Keep the known-working iPad path. On iPhone, never hide a measured row.
    if (UIDevice.currentDevice.userInterfaceIdiom==UIUserInterfaceIdiomPhone) return;
    UIView *post=XEPostAncestor(v);
    UIView *container=XEMediaAttributionAncestor(v,post);
    NSNumber *prior=objc_getAssociatedObject(v,&XEEmptyAttributionKey);
    // Accept custom text-rendering leaves on iPhone as well as UILabel.
    // Avoid reading unrelated container accessibility summaries.
    NSString *name=NSStringFromClass(v.class).lowercaseString;
    BOOL textView=[v isKindOfClass:UILabel.class] || [v.layer isKindOfClass:CATextLayer.class] ||
        [name containsString:@"label"] || [name containsString:@"textview"] ||
        [name containsString:@"textnode"] || [name containsString:@"attributedtext"];
    if (!container && !prior && (!textView || !post)) return;
    NSString *normalized=XEAttributionNormalized(XEAttributionText(v));
    BOOL match=NO;
    if (XEAttributionPlaceholder(normalized)) {
        if (!container && post && XENativeMediaBranch(v,post)) {
            for (UIView *p=v;p && p!=post;p=p.superview) {
                NSString *kind=NSStringFromClass(p.class).lowercaseString;
                if ([kind containsString:@"attribution"] || [kind containsString:@"credit"] ||
                    [kind containsString:@"mediametadata"]) { container=p; break; }
            }
        }
        if (container) {
            // Prefer the enclosing native attribution component over a text leaf.
            UIView *scope=container;
            for (UIView *p=container.superview;p && p!=post;p=p.superview) {
                NSString *name=NSStringFromClass(p.class).lowercaseString;
                if ([name containsString:@"attribution"] || [name containsString:@"credit"]) scope=p;
                else break;
            }
            match=!XEAttributionHasRealText(scope,v);
        } else if (post && XENativeMediaBranch(v,post) && normalized.length>1 && ![normalized isEqualToString:@"From:"]) {
            match=YES;
        }
    }
    if (match) {
        if (!prior) {
            objc_setAssociatedObject(v,&XEEmptyAttributionKey,@(v.hidden),OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            static NSMutableSet<NSString *> *reported;
            if (!reported) reported=[NSMutableSet new];
            NSString *kind=NSStringFromClass(v.class);
            if (![reported containsObject:kind]) {
                [reported addObject:kind];
                NSLog(@"[XEnhanced] empty media attribution hidden: %@",kind);
            }
        }
        if (!XEEmptyAttributionLabels) XEEmptyAttributionLabels=[NSHashTable weakObjectsHashTable];
        [XEEmptyAttributionLabels addObject:v];
        if (!v.hidden) v.hidden=YES;
    } else if (prior) {
        if (v.hidden) v.hidden=prior.boolValue;
        objc_setAssociatedObject(v,&XEEmptyAttributionKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
        [XEEmptyAttributionLabels removeObject:v];
    }
}
// X 12.49: the lower video-details gate only checks media type and display
// context. Inspect the actual entity rather than relying on the status model's
// optional accessors. Native details sizing also uses a separate content test.
// Preserve unknown entities, real names, titles and descriptions.
typedef NS_ENUM(NSUInteger, XEVideoContentState) {
    XEVideoContentUnknown=0, XEVideoContentPresent=1, XEVideoContentEmpty=2
};
static BOOL (*XEOrigNativeVideoDetails)(id,SEL,id,unsigned long long,long long);
static BOOL (*XEOrigEntityVideoGate)(id,SEL,id,long long,BOOL);
static BOOL (*XEOrigEntityVideoVisible)(id,SEL,id,unsigned long long);
static CGSize (*XEOrigEntityVideoSize)(id,SEL,unsigned long long,id,unsigned long long,id);
static BOOL XEVideoDetailsGetter(id owner, NSString *key, id __strong *result) {
    SEL sel=NSSelectorFromString(key);
    if (!owner || !XEHasObjectReturn(object_getClass(owner),sel,2)) return NO;
    *result=XEGet(owner,key);
    return YES;
}
static XEVideoContentState XEVideoStringState(id value) {
    if (!value || value==NSNull.null) return XEVideoContentEmpty;
    if (![value isKindOfClass:NSString.class]) return XEVideoContentUnknown;
    return XEAttributionNormalized(value).length?XEVideoContentPresent:XEVideoContentEmpty;
}
static XEVideoContentState XEVideoEntityContent(id entity) {
    if (!entity) return XEVideoContentUnknown;
    // These selectors are called by T1StatusPhotoVideoDetailsView itself.
    // Require known getters; do not interpret an absent selector as empty.
    id source=nil,reference=nil,name=nil,username=nil,title=nil,description=nil;
    if (!XEVideoDetailsGetter(entity,@"title",&title) ||
        !XEVideoDetailsGetter(entity,@"mediaDescription",&description) ||
        !XEVideoDetailsGetter(entity,@"sourceUser",&source)) return XEVideoContentUnknown;
    XEVideoContentState t=XEVideoStringState(title),d=XEVideoStringState(description);
    if (t==XEVideoContentPresent || d==XEVideoContentPresent) return XEVideoContentPresent;
    if (t==XEVideoContentUnknown || d==XEVideoContentUnknown) return XEVideoContentUnknown;
    if (!source || source==NSNull.null) return XEVideoContentEmpty;
    if (!XEVideoDetailsGetter(source,@"userReference",&reference)) return XEVideoContentUnknown;
    if (!reference || reference==NSNull.null) return XEVideoContentEmpty;
    if (!XEVideoDetailsGetter(reference,@"displayFullName",&name) ||
        !XEVideoDetailsGetter(reference,@"displayUsername",&username)) return XEVideoContentUnknown;
    XEVideoContentState n=XEVideoStringState(name),u=XEVideoStringState(username);
    if (n==XEVideoContentPresent || u==XEVideoContentPresent) return XEVideoContentPresent;
    if (n==XEVideoContentUnknown || u==XEVideoContentUnknown) return XEVideoContentUnknown;
    return XEVideoContentEmpty;
}
static BOOL XEVideoEntityIsEmpty(id entity) {
    @try {
        XEVideoContentState state=XEVideoEntityContent(entity);
        return state==XEVideoContentEmpty;
    } @catch (NSException *exception) {
        (void)exception; return NO;
    }
}
static BOOL XENativeVideoDetails(id cls,SEL cmd,id model,unsigned long long options,long long displayType) {
    BOOL original=XEOrigNativeVideoDetails(cls,cmd,model,options,displayType);
    if (!original || UIDevice.currentDevice.userInterfaceIdiom!=UIUserInterfaceIdiomPhone) return original;
    if (XEBool(model,@"isPromoted") || XEBool(model,@"isAdPreviewTweet") || XEBool(model,@"isAdsVideoCard")) return original;
    @try {
        id info=XEGet(model,@"primaryMediaInfo");
        if (XEVideoEntityIsEmpty(XEGet(info,@"mediaEntity"))) {
            return NO;
        }
    } @catch (NSException *exception) { (void)exception; }
    return original;
}
static BOOL XEEntityVideoGate(id cls,SEL cmd,id entity,long long context,BOOL mixed) {
    BOOL original=XEOrigEntityVideoGate(cls,cmd,entity,context,mixed);
    if (!original || UIDevice.currentDevice.userInterfaceIdiom!=UIUserInterfaceIdiomPhone) return original;
    if (XEVideoEntityIsEmpty(entity)) { return NO; }
    return original;
}
static BOOL XEEntityVideoVisible(id cls,SEL cmd,id entity,unsigned long long style) {
    BOOL original=XEOrigEntityVideoVisible(cls,cmd,entity,style);
    if (UIDevice.currentDevice.userInterfaceIdiom!=UIUserInterfaceIdiomPhone || (style!=1 && style!=2)) return original;
    if (original && XEVideoEntityIsEmpty(entity)) { return NO; }
    return original;
}
static CGSize XEEntityVideoSize(id cls,SEL cmd,unsigned long long width,id entity,unsigned long long style,id switches) {
    if (UIDevice.currentDevice.userInterfaceIdiom==UIUserInterfaceIdiomPhone && (style==1 || style==2)) {
        if (XEVideoEntityIsEmpty(entity)) {
            return CGSizeMake((CGFloat)width,0);
        }
    }
    return XEOrigEntityVideoSize(cls,cmd,width,entity,style,switches);
}
static IMP XEVideoInstallMethod(Class cls, NSString *selector, BOOL classMethod,
    const char *ret, const char *arguments, IMP replacement) {
    if (!cls) return NULL;
    Class target=classMethod?object_getClass(cls):cls;
    SEL sel=NSSelectorFromString(selector);
    Method m=class_getInstanceMethod(target,sel);
    NSUInteger count=strlen(arguments);
    if (!m || method_getNumberOfArguments(m)!=count+2) return NULL;
    char type[64]={0}; method_getReturnType(m,type,sizeof(type));
    if (ret[0]=='{') {
        if (strcmp(type,@encode(CGSize))!=0) return NULL;
    } else if (!strchr(ret,type[0]) || !type[0]) return NULL;
    for (NSUInteger i=0;i<count;i++) {
        char allowed[3]={arguments[i],0,0};
        if (arguments[i]=='B') { allowed[1]='c'; }
        if (!XEArgumentMatches(m,(unsigned int)i+2,allowed)) return NULL;
    }
    return XEReplace(target,sel,replacement);
}
static void XEInstallPhoneNativeVideoDetails(void) {
    Class forward=NSClassFromString(@"T1StatusPhotoVideoForwardView");
    Class inlineVideo=NSClassFromString(@"T1InlineVideoView");
    Class details=NSClassFromString(@"T1StatusPhotoVideoDetailsView");
    if (!XEOrigNativeVideoDetails) XEOrigNativeVideoDetails=(__typeof__(XEOrigNativeVideoDetails))XEVideoInstallMethod(forward,@"_t1_shouldShowVideoDetailsForStatusViewModel:options:displayType:",YES,"Bc","@Qq",(IMP)XENativeVideoDetails);
    if (!XEOrigEntityVideoGate) XEOrigEntityVideoGate=(__typeof__(XEOrigEntityVideoGate))XEVideoInstallMethod(inlineVideo,@"shouldShowVideoDetailsForMediaEntity:inDisplayContext:isMixedMediaGrid:",YES,"Bc","@qB",(IMP)XEEntityVideoGate);
    if (!XEOrigEntityVideoVisible) XEOrigEntityVideoVisible=(__typeof__(XEOrigEntityVideoVisible))XEVideoInstallMethod(details,@"hasVisibleContentForMediaEntity:displayStyle:",YES,"Bc","@Q",(IMP)XEEntityVideoVisible);
    if (!XEOrigEntityVideoSize) XEOrigEntityVideoSize=(__typeof__(XEOrigEntityVideoSize))XEVideoInstallMethod(details,@"preferredSizeForMaxWidth:mediaEntity:displayStyle:featureSwitches:",YES,"{","Q@Q@",(IMP)XEEntityVideoSize);
}
static void XEInstallNativeAttributionLayout(void) {
    if (UIDevice.currentDevice.userInterfaceIdiom==UIUserInterfaceIdiomPhone) {
        XEInstallPhoneNativeVideoDetails();
        return;
    }
    static NSMutableSet<NSString *> *installed;
    if (!installed) installed=[NSMutableSet new];
    for (NSString *name in @[@"T1MediaAttachmentAttributionView", @"T1FoundMediaItemAttributionView", @"T1MediaAttachmentHashtagVideoAttributionView", @"T1TwitterSwift.MediaAttributionPillView", @"_TtC14T1TwitterSwift24MediaAttributionPillView", @"T1MediaAttachmentView", @"T1MediaAttachmentsViewCell", @"T1StatusViewAttachmentContainerView", @"T1TwitterSwift.StatusMediaMetadataView", @"_TtC14T1TwitterSwift23StatusMediaMetadataView"]) {
        Class cls=NSClassFromString(name);
        if (!cls || ![cls isSubclassOfClass:UIView.class]) continue;
        NSString *className=NSStringFromClass(cls);
        if ([installed containsObject:className]) continue;
        if (([name isEqualToString:@"T1MediaAttachmentView"] || [name isEqualToString:@"T1MediaAttachmentsViewCell"] ||
            [name isEqualToString:@"T1StatusViewAttachmentContainerView"] || [name containsString:@"StatusMediaMetadataView"]) &&
            UIDevice.currentDevice.userInterfaceIdiom!=UIUserInterfaceIdiomPhone) continue;
        SEL sel=@selector(layoutSubviews);
        Method m=class_getInstanceMethod(cls,sel);
        if (!m || method_getNumberOfArguments(m)!=2) continue;
        char type[8]={0}; method_getReturnType(m,type,sizeof(type));
        if (type[0]!='v') continue;
        IMP previous=method_getImplementation(m);
        IMP replacement=imp_implementationWithBlock(^(UIView *view) {
            ((void(*)(id,SEL))previous)(view,sel);
            if (NSThread.isMainThread) {
                for (UIView *child in XEViewTree(view,120)) XERefreshEmptyAttribution(child);
            }
        });
        if (!replacement) continue;
        if (!XEReplace(cls,sel,replacement)) { imp_removeBlock(replacement); continue; }
        [installed addObject:className];
        NSLog(@"[XEnhanced] native media attribution hook installed %@",className);
    }
}
static void XEAvatarViewTick(void) {
    XEInstallNativeAttributionLayout();
    for (UIView *label in XEEmptyAttributionLabels.allObjects) XERefreshEmptyAttribution(label);
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (![scene isKindOfClass:UIWindowScene.class] || scene.activationState!=UISceneActivationStateForegroundActive) continue;
        for (UIWindow *window in ((UIWindowScene *)scene).windows) {
            for (UIView *v in XEFeatureVisibleTree(XEFeatureScanRoot(window),3800)) {
                if (!XEIsPostView(v)) continue;
                if (XEAvatarEnabled()) XEAvatarWatchPost(v);

                if (UIDevice.currentDevice.userInterfaceIdiom!=UIUserInterfaceIdiomPhone)
                    for (UIView *child in XEViewTree(v,400)) XERefreshEmptyAttribution(child);
                // Request layout only on first discovery or preference change; never race UIKit with timer frame writes.
                if (XEAvatarEnabled() && [objc_getAssociatedObject(v,&XEAvatarAppliedSizeKey) integerValue]!=XEAvatarSize()) {
                    [v setNeedsLayout];
                } else if (!XEAvatarEnabled() && objc_getAssociatedObject(v,&XEAvatarAppliedSizeKey)) {
                    XEAvatarRestorePost(v);
                    objc_setAssociatedObject(v,&XEAvatarAppliedSizeKey,nil,OBJC_ASSOCIATION_RETAIN_NONATOMIC);
                    [v setNeedsLayout];
                }
            }
        }
    }
}

static void XETimelineTick(void) {
    XEAvatarViewTick();
    BOOL compact=[XEPrefs() boolForKey:XECompactKey];
    NSArray *style=XEPostTypography(compact);
    BOOL active=compact || XETypographyIsCustom(style);
    for (UIView *v in XEBodyFontViews.allObjects) {
        if (!v.window && active) continue;
        XEBodyRefreshTypography(v,XEPostHasManyMedia(XEPostAncestor(v))?@[@100,@"",@""]:style);
    }
    for (UIView *v in XETimelineModified.allObjects) {
        UIView *post=XEPostAncestor(v);
        BOOL inPost=post && !XEPostHasManyMedia(post) && !XENativeMediaBranch(v,post);
        XETimelineAdjustView(v,inPost && compact,inPost?style:@[@100,@"",@""]);
        if (!inPost) [XETimelineModified removeObject:v];
    }
    XECompactRestoreConstraints(compact);
    if (!compact) for (UIScrollView *list in XECompactSizingLists.allObjects) XECompactSizingMode(list,NO);
    XECompactRelayout();
    if (!active) { [XETimelineModified removeAllObjects]; return; }
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (![scene isKindOfClass:UIWindowScene.class] || scene.activationState!=UISceneActivationStateForegroundActive) continue;
        for (UIWindow *window in ((UIWindowScene *)scene).windows) XEApplyHomePreferences(window,compact,style);
    }
    XECompactRelayout();
}

__attribute__((constructor)) static void XEStart(void) {
    dispatch_async(dispatch_get_main_queue(), ^{
        [XEPrefs() removeObjectForKey:@"XEnhanced.PlaybackSpeed"];
        [XEPrefs() removeObjectForKey:@"XEnhanced.StartupFeed"];
        [XEPrefs() removeObjectForKey:@"XEnhanced.BackgroundPlayback"];
        [XEPrefs() removeObjectForKey:@"XEnhanced.ResumeTimeline"];
        [XEPrefs() removeObjectForKey:@"XEnhanced.StartupRefresh"];
        [XEPrefs() removeObjectForKey:XELegacyClassicAppearanceKey];
        [XEPrefs() removeObjectForKey:XELegacyGlassSettingsKey];
        for (NSInteger feed=0; feed<3; feed++) {
            NSString *key=[NSString stringWithFormat:@"XEnhanced.HomeOffset%ld",(long)feed];
            [XEPrefs() removeObjectForKey:key];
            [XEPrefs() removeObjectForKey:[key stringByAppendingString:@".Anchor"]];
        }
        [XEPrefs() registerDefaults:XEBackupDefaults()];
        XEApplyAppearance();
        XEInstallCopy(); XEInstallLayout(); XEInstallWindowGesture(); XEInstallVideoMenu(); XEInstallMediaPreferences(); XEInstallProfileFeatures(); XEInstallNativePresentation(); XEInstallBodyTypography(); XEInstallWebLoginHooks(); XEInstallNativeAttributionLayout();
        [NSNotificationCenter.defaultCenter addObserverForName:UIApplicationDidBecomeActiveNotification
          object:nil queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *note) {
            (void)note; XEApplyAppearance(); XEInstallCopy(); XEInstallLayout(); XEInstallWindowGesture(); XEInstallVideoMenu(); XEInstallMediaPreferences(); XEInstallProfileFeatures(); XEInstallNativePresentation(); XEInstallBodyTypography(); XEInstallWebLoginHooks();
        }];
        [NSNotificationCenter.defaultCenter addObserverForName:UISceneDidActivateNotification
          object:nil queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *note) { (void)note; XEApplyAppearance(); }];
        [NSNotificationCenter.defaultCenter addObserverForName:UIWindowDidBecomeKeyNotification
          object:nil queue:NSOperationQueue.mainQueue usingBlock:^(NSNotification *note) { (void)note; XEApplyAppearance(); }];
        NSTimer *railTimer=[NSTimer timerWithTimeInterval:1.0/30.0 repeats:YES block:^(NSTimer *timer) {
            (void)timer; if (UIApplication.sharedApplication.applicationState==UIApplicationStateActive) XERailTrackingTick();
        }];
        [NSRunLoop.mainRunLoop addTimer:railTimer forMode:NSRunLoopCommonModes];
        NSTimer *themeTimer=[NSTimer timerWithTimeInterval:0.30 repeats:YES block:^(NSTimer *timer) {
            (void)timer;
            if (UIApplication.sharedApplication.applicationState!=UIApplicationStateActive) return;
            if ([XEPrefs() boolForKey:XECustomThemeKey] || [XEPrefs() integerForKey:XEThemeKey]==3) XEApplyCustomTheme();
            if ([XEPrefs() boolForKey:XESplitEnabledKey])
                for (XERailState *state in XEPinnedRails.allObjects) XERouteRepairMountedDetail(state);
        }];
        [NSRunLoop.mainRunLoop addTimer:themeTimer forMode:NSRunLoopCommonModes];
        [NSTimer scheduledTimerWithTimeInterval:1.5 repeats:YES block:^(NSTimer *timer) {
            (void)timer;
            if (UIApplication.sharedApplication.applicationState!=UIApplicationStateActive) return;
            if (XEHasAccentOverride()) XEApplyViewAccents();
            XETimelineTick();
            XEConvenienceTick();
            if (![XEPrefs() boolForKey:XEPlayerResumeKey]) [XEPlayerPositions removeAllObjects];
            XEPhoneNavTick();
        }];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)),
            dispatch_get_main_queue(), ^{ XEApplyAppearance(); XEInstallCopy(); XEInstallLayout(); XEInstallWindowGesture(); XEInstallVideoMenu(); XEInstallMediaPreferences(); XEInstallProfileFeatures(); XEInstallNativePresentation(); XEInstallBodyTypography(); XEInstallWebLoginHooks(); });
    });
}
