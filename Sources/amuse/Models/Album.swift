import Foundation

struct Album: Identifiable {
    let id = UUID()
    let title: String
    let artist: String
    let year: Int
    let tracks: [Track]

    var trackCount: Int { tracks.count }
}
