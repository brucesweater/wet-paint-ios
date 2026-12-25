# Wet Paint (iOS)

The Wet Paint gallery as an iPhone and iPad app: The Starry Night, Starry Night Over the Rhône, The Scream,
Mona Lisa and The Soft Hour, rebuilt in brushstrokes you can step inside.

The app is a thin native shell. The gallery itself is the same page as the website
(source in `src` of [wet-paint](https://github.com/brucesweater/wet-paint)), shown full-screen in a `WKWebView`.

## Files

- `WetPaint/App/WetPaintApp.swift`: the app; sets the audio session so the gallery is heard with the ring switch on silent,
  hides the status bar and home indicator, keeps the screen awake.
- `WetPaint/App/GalleryView.swift`: the web view, and `BundleFiles`, which serves the bundled page at
  `wetpaint://gallery/` so it has a real origin (a visitor's chosen music track and settings persist).
- `WetPaint/Web/index.html`: the gallery, generated. Do not edit it here.
- `WetPaint/Assets.xcassets`: app icon (painted from the gallery's own Starry Night sky), launch colour.
- `Config/Info.plist`: launch screen.

## Updating the gallery

Edit the web project in `src` of [wet-paint](https://github.com/brucesweater/wet-paint), then:

```
Tools/sync-web.sh     # rebuilds the web page and copies it in, with phone tweaks
Tools/run.sh          # sync + build + install + launch on the iPhone 17 Pro simulator (errors only)
SIM=<udid> Tools/run.sh
```

## Offline

three.js r128 is loaded from `WetPaint/Web/three.min.js` if that file is there, and otherwise from cdnjs,
so for now the app needs a connection on launch. Dropping `three.min.js` (r128) into `WetPaint/Web/` makes it
fully offline. The fonts (Fraunces, Albert Sans) come from Google Fonts when online and fall back to
Iowan Old Style and Avenir Next, which every iPhone has.

## Settings

Bundle id `com.brucegao.wetpaint`, automatic signing, iOS 18+, iPhone and iPad,
portrait and landscape.

## Made with

Built with [Claude Code](https://claude.com/claude-code), an AI coding tool, from my ideas and direction.

## License

The code is under the [GNU GPL v3](LICENSE). The app's name and icon aren't part of that license, so please use your own if you publish a version.
