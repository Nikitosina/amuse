import SwiftTUI

struct StatusBarView: View {
    let nowPlaying: String
    let isPlaying: Bool
    let onRefresh: () -> Void
    let onToggle: () -> Void

    var body: some View {
        HStack {
            Button("Refresh") { onRefresh() }
            Button(isPlaying ? "Pause" : "Play") { onToggle() }
            Spacer()
            Text(nowPlaying)
        }
        .padding()
        .border()
    }
}
