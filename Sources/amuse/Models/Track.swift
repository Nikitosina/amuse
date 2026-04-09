import Foundation

struct Track: Identifiable {
    let id: UInt64
    let title: String
    let artist: String
    let trackNumber: Int
    let duration: TimeInterval
    let fileURL: URL?

    var durationString: String {
        let total = Int(duration)
        let minutes = total / 60
        let seconds = total % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
}
