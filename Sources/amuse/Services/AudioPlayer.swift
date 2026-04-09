import Foundation

final class AudioPlayer {
    static let shared = AudioPlayer()

    private(set) var isPlaying = false

    func play(track: Track) {
        isPlaying = true
        // persistent ID as 16-char uppercase hex matches Music.app's AppleScript "persistent ID"
        let hexId = String(format: "%016llX", track.id)
        osascript("""
            tell application "Music"
                play (first track of library playlist 1 whose persistent ID is "\(hexId)")
            end tell
            """)
    }

    func pause() {
        isPlaying = false
        osascript("tell application \"Music\" to pause")
    }

    func resume() {
        isPlaying = true
        osascript("tell application \"Music\" to play")
    }

    func stop() {
        isPlaying = false
        osascript("tell application \"Music\" to stop")
    }

    func toggle() {
        if isPlaying { pause() } else { resume() }
    }

    private func osascript(_ script: String) {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/osascript")
        process.arguments = ["-e", script]
        try? process.run()
    }
}
