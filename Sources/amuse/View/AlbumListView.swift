import Foundation
import SwiftTUI

struct AlbumListView: View {
    let albums: [Album]
    let searchText: String
    @Binding var selectedAlbumId: UUID?

    private var filtered: [Album] {
        guard !searchText.isEmpty else { return albums }
        let q = searchText.lowercased()
        return albums.filter {
            $0.title.lowercased().contains(q) || $0.artist.lowercased().contains(q)
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("Albums")
                Spacer()
                Text("\(filtered.count)")
            }
            .padding()
            .border()

            ScrollView {
                ForEach(filtered) { album in
                    Button(albumLabel(album)) {
                        selectedAlbumId = album.id
                    }
                }
            }
        }
    }

    private func albumLabel(_ album: Album) -> String {
        let year = album.year > 0 ? " (\(album.year))" : ""
        return "\(album.artist) — \(album.title)\(year)"
    }
}
