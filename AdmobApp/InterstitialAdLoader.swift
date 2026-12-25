@preconcurrency import GoogleMobileAds
import Observation

/// Keeps one interstitial ready. An ad can be shown once, so it loads the next one after each.
@MainActor
@Observable
final class InterstitialAdLoader: NSObject {
    private(set) var isReady = false
    private(set) var error: String?

    @ObservationIgnored private var ad: InterstitialAd?

    func load() async {
        error = nil
        do {
            let ad = try await InterstitialAd.load(with: AdUnits.interstitial, request: Request())
            ad.fullScreenContentDelegate = self
            self.ad = ad
            isReady = true
        } catch {
            self.error = error.localizedDescription
        }
    }

    func show() {
        guard let ad else { return }
        isReady = false
        // Without a view controller it uses the one of the main window.
        ad.present(from: nil)
    }
}

extension InterstitialAdLoader: @preconcurrency FullScreenContentDelegate {
    func adDidDismissFullScreenContent(_ ad: any FullScreenPresentingAd) {
        Task { await load() }
    }

    func ad(_ ad: any FullScreenPresentingAd, didFailToPresentFullScreenContentWithError error: any Error) {
        self.error = error.localizedDescription
    }
}
