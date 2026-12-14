// Instabox SDK exists test.

import XCTest

@testable import InstaboxSdk

final class ExistsTest: XCTestCase {
  func testMode() {
    let testsdk = InstaboxSDK.testSDK(nil, nil)
    XCTAssertEqual(testsdk.mode, "test")
  }
}
