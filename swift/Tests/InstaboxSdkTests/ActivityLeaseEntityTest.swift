// activity_lease entity test (generated from the API model).

import XCTest

@testable import InstaboxSdk

final class ActivityLeaseEntityTest: XCTestCase {
  func testInstance() {
    let sdk = InstaboxSDK.testSDK(nil, nil)
    let ent = sdk.ActivityLease()
    XCTAssertEqual(ent.getName(), "activity_lease")
  }

  func testFreed() throws {
    struct Held { weak var ent: InstaboxEntityBase? }
    let sdk = InstaboxSDK.testSDK(vm(("entity", .map(vm(("activity_lease", .map(vm(
      ("f1", .map(vm(("id", .string("f1"))))),
      ("f2", .map(vm(("id", .string("f2")))))))))))), nil)

    var made = Held()
    do {
      let ent = sdk.ActivityLease()
      made.ent = ent
    }
    XCTAssertNil(made.ent, "an entity the caller let go outlived its scope")
  }

  // An invalid request fails with validate's own error, before it is sent.
  func testValidate() throws {
    try XCTSkipUnless(ActivityLeaseEntityTest.hasFeature("validate"), "feature not present in this SDK: validate")
    let client = InstaboxSDK.testSDK(nil, vm(("feature", .map(vm(("validate", .map(vm(("active", .bool(true))))))))))
    var err: Error? = nil
    do { _ = try client.ActivityLease().update(vm(("id", .int(1)), ("machine_id", .string("x"))), nil) } catch { err = error }
    XCTAssertEqual((err as? InstaboxError)?.code, "validate_failed",
      "expected validate_failed, got \(String(describing: err))")
  }

  // True when this SDK was generated with the named feature.
  static func hasFeature(_ name: String) -> Bool {
    gp(SdkConfig.makeConfig(), "feature").asMap?.entries[name] != nil
  }
}
