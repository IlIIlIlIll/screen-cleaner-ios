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
    var body: some View {
        Color.black
            .ignoresSafeArea()
            .statusBarHidden(true)
            .persistentSystemOverlays(.hidden)
            .onAppear {
                UIApplication.shared.isIdleTimerDisabled = true
            }
            .onDisappear {
                UIApplication.shared.isIdleTimerDisabled = false
            }
            .gesture(
                LongPressGesture(minimumDuration: 3)
                    .onEnded { _ in
                        UIApplication.shared.isIdleTimerDisabled = false
                        exit(0)
                    }
            )
    }
}
