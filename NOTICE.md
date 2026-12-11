# Third-party attribution

XEnhanced contains original modifications and code adapted from [NeoFreeBird/app](https://github.com/NeoFreeBird/app), licensed under GPL-3.0. Credit belongs to the respective upstream authors and contributors. The upstream source and history remain available at that repository.

The development source identifies NeoFreeBird v7.4.0 as the basis of the WebLogin integration. The referenced implementation for navigation, translation and advertisement filtering was also reviewed at commit [`d3173e5ecd8a3592d1f60626a3beb3a4bd5e6a08`](https://github.com/NeoFreeBird/app/tree/d3173e5ecd8a3592d1f60626a3beb3a4bd5e6a08).

- `WebLogin/`, `Hooks/WebCreateTweet/`, `WebXTID.js`: upstream-derived code; comments have been translated and integration adapted.
- `Core/BHTBundle.*`, `Core/BHTSettings.*`, `Hooks/HookHelpers.h`: compatibility interfaces and adapters derived from or modeled on upstream components.
- `XEWebLoginHooks.m`: adapted hook registration for the XEnhanced build system.
- `XEAccessoryPanel.m`: XEnhanced UI implementation, including adaptations and references to upstream navigation, theme, timeline, media, feature-switch and ad-filter implementations.

Original notices in source files have been retained. See [upstream LICENSE](https://github.com/NeoFreeBird/app/blob/v7/LICENSE) for the upstream license. XEnhanced is not an official X or NeoFreeBird product.

Before publishing, the maintainer should confirm their rights to all original and third-party material, preserve any additional applicable notices, and ensure that distributed binaries correspond to the published source.
