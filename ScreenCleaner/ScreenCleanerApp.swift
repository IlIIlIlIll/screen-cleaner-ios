import SwiftUI
import UIKit

@main
struct ScreenCleanerApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var originalBrightness: CGFloat = UIScreen.main.brightness

    var body: some View {
        Color.black
            .ignoresSafeArea()
            .statusBarHidden(true)
            .persistentSystemOverlays(.hidden)
            .onAppear {
                originalBrightness = UIScreen.main.brightness
                UIScreen.main.brightness = 0
                UIApplication.shared.isIdleTimerDisabled = true
            }
            .onDisappear {
                UIScreen.main.brightness = originalBrightness
                UIApplication.shared.isIdleTimerDisabled = false
            }
            .gesture(
                LongPressGesture(minimumDuration: 3)
                    .onEnded { _ in
                        UIScreen.main.brightness = originalBrightness
                        UIApplication.shared.isIdleTimerDisabled = false
                        exit(0)
                    }
            )
    }
}
