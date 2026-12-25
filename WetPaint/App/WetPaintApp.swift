import SwiftUI
import AVFoundation

/// Wet Paint: a gallery of living paintings rebuilt in brushstrokes you can step inside.
/// The gallery itself is the same page as the web version (bundled in `Web/`), shown full-screen.
@main
struct WetPaintApp: App {
    init() {
        // The gallery's music and its struck stars should be heard even with the ring switch on silent,
        // without stopping whatever else the visitor is listening to.
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [.mixWithOthers])
    }

    var body: some Scene {
        WindowGroup {
            GalleryView()
                .ignoresSafeArea()
                .background(Color("LaunchBackground"))
                .statusBarHidden(true)
                .persistentSystemOverlays(.hidden)
                .onAppear { UIApplication.shared.isIdleTimerDisabled = true }
        }
    }
}
