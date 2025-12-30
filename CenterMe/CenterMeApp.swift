import SwiftUI

@main
struct MeditationApp: App {
    // We can also initialize things here if needed, but AudioManager handles session setup.
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
