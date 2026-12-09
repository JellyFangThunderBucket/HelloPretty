import SwiftUI

@main
struct HelloPrettyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    private let compliments = [
        "Hey, you're pretty.",
        "You make the world a little brighter.",
        "You have a lovely smile.",
        "There's something wonderful about you."
    ]

    @State private var complimentIndex = 0

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "heart.fill")
                .font(.largeTitle)
                .foregroundStyle(.pink)
                .accessibilityHidden(true)

            Text(compliments[complimentIndex])
                .font(.title.bold())
                .multilineTextAlignment(.center)

            Button("Another compliment") {
                complimentIndex = (complimentIndex + 1) % compliments.count
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
