import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "ruler")
                .font(.system(size: 48))
                .foregroundStyle(.secondary)

            Text("Screen Center")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Find the exact center of your screen")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Button(action: {
                OverlayWindowController.shared.show()
            }) {
                Label("Show Center Line", systemImage: "arrow.down.to.line")
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .keyboardShortcut(.return, modifiers: [])

            Text("Click or press any key to dismiss")
                .font(.caption)
                .foregroundStyle(.tertiary)
        }
        .padding(48)
        .frame(width: 380, height: 280)
    }
}
