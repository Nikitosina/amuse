import SwiftTUI

struct WaveformView: View {
    let bars: [Int]  // values 0–8

    var body: some View {
        VStack(spacing: 0) {
            ForEach(0..<6, id: \.self) { row in
                Text(rowString(row: row))
                    .foregroundColor(.yellow)
            }
        }
        .frame(maxWidth: .infinity)
        .border()
    }

    // row 0 = top (only tallest bars visible), row 5 = bottom (all bars visible)
    private func rowString(row: Int) -> String {
        let threshold = 5 - row
        return bars.map { $0 > threshold ? "█" : " " }.joined()
    }
}
