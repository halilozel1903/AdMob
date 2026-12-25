import GoogleMobileAds
import SwiftUI

@main
struct AdmobAppApp: App {
    init() {
        MobileAds.shared.start()
    }

    var body: some Scene {
        WindowGroup {
            AdsView()
        }
    }
}
