import SwiftTUI

@main
struct amuse {
    static func main() {
        let albums = MusicLibrary.load()
        Application(rootView: ContentView(albums: albums)).start()
    }
}
