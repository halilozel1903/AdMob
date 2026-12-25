import SwiftUI

struct AdsView: View {
    @State private var interstitial = InterstitialAdLoader()

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("A banner stays at the bottom of the screen. An interstitial covers the screen between two steps of an app.")
                    .foregroundStyle(.secondary)
                Button(interstitial.isReady ? "Show an interstitial" : "Loading an ad", action: interstitial.show)
                    .buttonStyle(.borderedProminent)
                    .controlSize(.large)
                    .disabled(!interstitial.isReady)
                if let error = interstitial.error {
                    Text(error).foregroundStyle(.red)
                    Button("Try again") { Task { await interstitial.load() } }
                }
                Spacer()
            }
            .padding()
            .navigationTitle("AdMob")
            .safeAreaInset(edge: .bottom) {
                BannerAd().frame(width: 320, height: 50).accessibilityIdentifier("banner")
            }
            .task { await interstitial.load() }
        }
    }
}

#Preview {
    AdsView()
}
