import SwiftTUI

struct TrackListView: View {
    let album: Album?
    @Binding var selectedTrackIndex: Int?
    let onPlay: (Track) -> Void

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(album?.title ?? "—")
                Spacer()
                if let album = album {
                    Text("\(album.trackCount)")
                }
            }
            .padding()
            .border()

            if let album = album {
                ScrollView {
                    ForEach(Array(album.tracks.enumerated()), id: \.offset) { index, track in
                        Button(trackLabel(track)) {
                            selectedTrackIndex = index
                            onPlay(track)
                        }
                    }
                }
            } else {
                Text("Select an album")
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }

    private func trackLabel(_ track: Track) -> String {
        "\(track.artist) — \(track.title)"
    }
}
