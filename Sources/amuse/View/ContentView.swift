import Foundation
import SwiftTUI

struct ContentView: View {
    let albums: [Album]

    @State private var searchText: String = ""
    @State private var selectedAlbumId: UUID? = nil
    @State private var selectedTrackIndex: Int? = nil
    @State private var isPlaying: Bool = false
    @State private var nowPlaying: String = "Nothing playing"
    @State private var waveformBars: [Int] = Array(repeating: 0, count: 200)

    private var selectedAlbum: Album? {
        guard let id = selectedAlbumId else { return nil }
        return albums.first { $0.id == id }
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .top, spacing: 0) {
                SidebarView(searchText: $searchText)
                    .frame(width: 22)

                AlbumListView(
                    albums: albums,
                    searchText: searchText,
                    selectedAlbumId: $selectedAlbumId
                )

                TrackListView(
                    album: selectedAlbum,
                    selectedTrackIndex: $selectedTrackIndex,
                    onPlay: playTrack
                )
                .frame(width: 36)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            WaveformView(bars: waveformBars)

            StatusBarView(
                nowPlaying: nowPlaying,
                isPlaying: isPlaying,
                onRefresh: {},
                onToggle: togglePlayback
            )
        }
    }

    private func togglePlayback() {
        AudioPlayer.shared.toggle()
        isPlaying = AudioPlayer.shared.isPlaying
    }

    private func playTrack(_ track: Track) {
        AudioPlayer.shared.play(track: track)
        isPlaying = true
        nowPlaying = "Playing: \(track.artist) — \(track.title)"
        scheduleWaveformUpdate()
    }

    private func scheduleWaveformUpdate() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.15) {
            guard self.isPlaying else {
                self.waveformBars = Array(repeating: 0, count: 200)
                return
            }
            var bars = self.waveformBars
            for i in bars.indices {
                let target = Int.random(in: 0...8)
                bars[i] = (bars[i] * 2 + target) / 3
            }
            self.waveformBars = bars
            self.scheduleWaveformUpdate()
        }
    }
}
