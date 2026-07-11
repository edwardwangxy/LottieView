import Lottie
import SwiftUI
import XCTest
@testable import LottieView

final class LottieViewTests: XCTestCase {
    func testConfigurationModifiersReturnConfiguredValue() {
        let view = LottieView(name: "missing", play: .constant(false))
            .setContentMode(mode: .scaleAspectFit)
            .setLoopMode(mode: .loop)
            .setSpeed(speed: 1.5)
        XCTAssertEqual(view.animationView.contentMode, .scaleAspectFit)
        XCTAssertEqual(view.animationView.loopMode, .loop)
        XCTAssertEqual(view.animationView.animationSpeed, 1.5)
    }

    func testMissingLocalAnimationStartsEmpty() {
        let view = LottieView(name: "definitely-not-a-resource", play: .constant(false))
        XCTAssertNil(view.animationView.animation)
    }

    func testCoordinatorRetainsConfiguredParent() {
        let view = LottieView(name: "missing", play: .constant(false))
        XCTAssertEqual(view.makeCoordinator().parent.name, "missing")
    }

    static var allTests = [
        ("testConfigurationModifiersReturnConfiguredValue", testConfigurationModifiersReturnConfiguredValue),
        ("testMissingLocalAnimationStartsEmpty", testMissingLocalAnimationStartsEmpty),
        ("testCoordinatorRetainsConfiguredParent", testCoordinatorRetainsConfiguredParent),
    ]
}
