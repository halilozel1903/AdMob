# AdMob App

[![CI](https://github.com/halilozel1903/AdMob/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/AdMob/actions/workflows/ci.yml)

Shows how to put a banner and an interstitial of AdMob in a SwiftUI app.

| Banner | Interstitial |
| :---: | :---: |
| <img src="docs/screenshots/banner.png" width="220" alt="Banner"> | <img src="docs/screenshots/interstitial.png" width="220" alt="Interstitial"> |

## How it works

- [`BannerAd.swift`](AdmobApp/BannerAd.swift) wraps the `BannerView` of the SDK in a `UIViewRepresentable`.
- [`InterstitialAdLoader.swift`](AdmobApp/InterstitialAdLoader.swift) loads an interstitial before it is needed. An ad can be shown once, so it loads the next one when the user closes it.
- [`AdUnits.swift`](AdmobApp/AdUnits.swift) has the ad units. They are the [test ads](https://developers.google.com/admob/ios/test-ads) of Google. Tapping real ads in your own app can close your AdMob account, so use test ads while you develop.

## Use your own ads

1. Create an app and ad units in [AdMob](https://admob.google.com).
2. Put the app ID in `AdmobApp-Info.plist` as `GADApplicationIdentifier`. The app crashes at the start without it.
3. Put the ad units in `AdUnits.swift`.
4. Ask for consent where the law needs it, and add the [`SKAdNetworkItems`](https://developers.google.com/admob/ios/privacy/strategies) of Google before you publish.

I wrote about the first version of this app in Turkish: [iOS Programlamada AdMob Kullanımı](https://medium.com/@halilozel1903/ios-programlamada-admob-kullan%C4%B1m%C4%B1-a73f5655b273)

## Build

Open `AdmobApp.xcodeproj` in Xcode 27 and run the app on iOS 17 or later. Xcode downloads the Google Mobile Ads SDK with Swift Package Manager.
