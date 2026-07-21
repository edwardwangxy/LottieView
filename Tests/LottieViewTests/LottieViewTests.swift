import Lottie
import SwiftUI
import XCTest
@testable import LottieView

@MainActor
final class LottieViewTests: XCTestCase {
    func testConstructionCanHopFromDetachedTask() async {
        let speed = await Task.detached {
            await MainActor.run {
                LottieView(name: "missing", play: .constant(false))
                    .setSpeed(speed: 2)
                    .animationView.animationSpeed
            }
        }.value

        XCTAssertEqual(speed, 2)
    }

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

}
