import SwiftUI

struct ContentView: View {
    @StateObject private var audioManager = AudioManager()
    
    var body: some View {
        ZStack {
            // Background Gradient
            LinearGradient(gradient: Gradient(colors: [Color(red: 0.1, green: 0.1, blue: 0.3), Color(red: 0.2, green: 0.3, blue: 0.5)]),
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .edgesIgnoringSafeArea(.all)
            
            VStack(spacing: 40) {
                // Title
                Text("CenterMe")
                    .font(.system(size: 40, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.top, 50)
                
                Spacer()
                
                // Play/Pause Button
                Button(action: {
                    audioManager.playPause()
                }) {
                    ZStack {
                        Circle()
                            .fill(Color.white.opacity(0.2))
                            .frame(width: 150, height: 150)
                            .scaleEffect(audioManager.isPlaying ? 1.5 : 1.0)
                            .animation(audioManager.isPlaying ? .easeInOut(duration: 3).repeatForever(autoreverses: true) : .default, value: audioManager.isPlaying)
                            .shadow(radius: 10)
                        
                        Image(systemName: audioManager.isPlaying ? "pause.fill" : "play.fill")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 50, height: 50) // Consistent geometry
                            .foregroundColor(.white)
                            .frame(width: 150, height: 150) // Center in circle
                    }
                }
                
                // Track Status
                if let player = audioManager.audioPlayer {
                   Text(audioManager.isPlaying ? "Follow along..." : "Paused")
                        .font(.title3)
                        .foregroundColor(.white.opacity(0.8))
                        .padding(.top, 20)
                    
                    // Countdown Timer
                    if audioManager.isPlaying {
                        let remainingTime = audioManager.totalDuration - audioManager.currentTime
                        Text(timeString(time: remainingTime))
                            .font(.system(size: 20, weight: .medium, design: .monospaced))
                            .foregroundColor(.white)
                            .padding(.top, 5)
                            .transition(.opacity)
                    }
                    
                    // Restart Button
                    Button(action: {
                        audioManager.restart()
                    }) {
                        Label("Restart", systemImage: "arrow.counterclockwise")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.white.opacity(0.8))
                            .padding(.top, 20)
                    }
                } else {
                    Text("Audio file not found")
                        .foregroundColor(.red)
                }

                Spacer()
                
                Text("straighttoai.com")
                    .font(.footnote)
                    .foregroundColor(.white.opacity(0.6))
                    .padding(.bottom, 30)
            }
        }
    }

    func timeString(time: TimeInterval) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
