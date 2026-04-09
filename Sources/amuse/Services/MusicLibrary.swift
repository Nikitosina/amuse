import Foundation
import iTunesLibrary

struct MusicLibrary {
    static func load() -> [Album] {
        guard let library = try? ITLibrary(apiVersion: "1.1") else { return [] }

        let songs: [ITLibMediaItem] = library.allMediaItems.filter { $0.mediaKind == .kindSong }

        struct AlbumKey: Hashable {
            let title: String
            let artist: String
        }

        let grouped: [AlbumKey: [ITLibMediaItem]] = Dictionary(grouping: songs) { item in
            AlbumKey(
                title: item.album.title ?? "Unknown Album",
                artist: item.album.albumArtist ?? item.artist?.name ?? "Unknown Artist"
            )
        }

        var albums: [Album] = []
        for (key, items) in grouped {
            let tracks: [Track] = buildTracks(from: items, albumArtist: key.artist)
            let year: Int = items.compactMap { $0.year > 0 ? $0.year : nil }.first ?? 0
            let album = Album(title: key.title, artist: key.artist, year: year, tracks: tracks)
            albums.append(album)
        }

        return albums.sorted { lhs, rhs in
            lhs.artist == rhs.artist ? lhs.title < rhs.title : lhs.artist < rhs.artist
        }
    }

    private static func buildTracks(from items: [ITLibMediaItem], albumArtist: String) -> [Track] {
        let sorted = items.sorted { $0.trackNumber < $1.trackNumber }
        return sorted.map { item in
            Track(
                id: item.persistentID.uint64Value,
                title: item.title,
                artist: item.artist?.name ?? albumArtist,
                trackNumber: item.trackNumber,
                duration: item.totalTime > 0 ? TimeInterval(item.totalTime) / 1000.0 : 0,
                fileURL: item.location
            )
        }
    }
}
