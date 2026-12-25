import XCTest

final class AdTests: AppTestCase {
    /// Loads the test ads of Google.
    func testShowsAnInterstitial() throws {
        let button = app.buttons["Show an interstitial"]
        waitFor(button, timeout: 60)
        sleep(10) // for the banner
        try screenshot("banner")

        button.tap()
        sleep(8)
        XCTAssertFalse(button.isHittable, "The ad does not cover the screen")
        try screenshot("interstitial")
    }
}
