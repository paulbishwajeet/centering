import Foundation
import AVFoundation
import Combine

class AudioManager: NSObject, ObservableObject {
    var audioPlayer: AVAudioPlayer?
    
    @Published var isPlaying = false
    @Published var totalDuration: TimeInterval = 0
    @Published var currentTime: TimeInterval = 0
    
    var timer: Timer?
    
    override init() {
        super.init()
        setupAudioSession()
        setupPlayer()
    }
    
    func setupAudioSession() {
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playback, mode: .default, options: [])
            try session.setActive(true)
        } catch {
            print("Failed to configure audio session: \(error)")
        }
    }
    
    func setupPlayer() {
        guard let url = Bundle.main.url(forResource: "meditation", withExtension: "mp3") else {
            print("Audio file 'meditation.mp3' not found in bundle.")
            return
        }
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.delegate = self
            audioPlayer?.prepareToPlay()
            totalDuration = audioPlayer?.duration ?? 0
        } catch {
            print("Failed to initialize audio player: \(error)")
        }
    }
    
    func playPause() {
        guard let player = audioPlayer else { return }
        
        if player.isPlaying {
            player.pause()
            isPlaying = false
            timer?.invalidate()
        } else {
            player.play()
            isPlaying = true
            startTimer()
        }
    }
    
    func stop() {
        audioPlayer?.stop()
        audioPlayer?.currentTime = 0
        currentTime = 0
        isPlaying = false
        timer?.invalidate()
    }
    
    func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self, let player = self.audioPlayer else { return }
            self.currentTime = player.currentTime
        }
    }
    
    func restart() {
        guard let player = audioPlayer else { return }
        player.currentTime = 0
        currentTime = 0
        
        if !player.isPlaying {
            player.play()
            isPlaying = true
            startTimer()
        }
    }
}

extension AudioManager: AVAudioPlayerDelegate {
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        DispatchQueue.main.async {
            self.isPlaying = false
        }
    }
}
