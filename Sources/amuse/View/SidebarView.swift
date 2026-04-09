import SwiftTUI

struct SidebarView: View {
    @Binding var searchText: String

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("amuse")
                .bold()
                .padding()

            Divider()

            TextField(placeholder: "Search…") { searchText = $0 }
                .padding()

            Divider()

            VStack(alignment: .leading, spacing: 1) {
                Text("Liked tracks")
                Text("Playlists")
                Text("Albums")
            }
            .padding()

            Spacer()
        }
        .border()
    }
}
