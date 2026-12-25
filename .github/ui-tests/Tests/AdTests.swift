import XCTest

final class AdTests: AppTestCase {
    /// Loads the test ads of Google.
    func testShowsAnInterstitial() throws {
        let button = app.buttons["Show an interstitial"]
        // The ad server does not always have an ad at once.
        for _ in 1...3 where !button.waitForExistence(timeout: 45) {
            if app.buttons["Try again"].exists { app.buttons["Try again"].tap() }
        }
        XCTAssertTrue(button.exists, "The screen shows: \(app.staticTexts.allElementsBoundByIndex.map(\.label))")
        sleep(10) // for the banner
        try screenshot("banner")

        button.tap()
        sleep(8)
        // The button says this from the tap on, so it can only be out of reach when the ad covers it.
        let covered = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "isHittable == false"), object: app.buttons["Loading an ad"]
        )
        XCTAssertEqual(XCTWaiter.wait(for: [covered], timeout: 30), .completed, "The ad does not cover the screen")
        try screenshot("interstitial")
    }
}
