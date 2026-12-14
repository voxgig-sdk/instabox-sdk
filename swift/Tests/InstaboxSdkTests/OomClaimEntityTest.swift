// oom_claim entity test (generated from the API model).

import XCTest

@testable import InstaboxSdk

final class OomClaimEntityTest: XCTestCase {
  func testInstance() {
    let sdk = InstaboxSDK.testSDK(nil, nil)
    let ent = sdk.OomClaim()
    XCTAssertEqual(ent.getName(), "oom_claim")
  }

  func testFreed() throws {
    struct Held { weak var ent: InstaboxEntityBase? }
    let sdk = InstaboxSDK.testSDK(vm(("entity", .map(vm(("oom_claim", .map(vm(
      ("f1", .map(vm(("id", .string("f1"))))),
      ("f2", .map(vm(("id", .string("f2")))))))))))), nil)

    var made = Held()
    do {
      let ent = sdk.OomClaim()
      made.ent = ent
    }
    XCTAssertNil(made.ent, "an entity the caller let go outlived its scope")
  }

  // An invalid request fails with validate's own error, before it is sent.
  func testValidate() throws {
    try XCTSkipUnless(OomClaimEntityTest.hasFeature("validate"), "feature not present in this SDK: validate")
    let client = InstaboxSDK.testSDK(nil, vm(("feature", .map(vm(("validate", .map(vm(("active", .bool(true))))))))))
    var err: Error? = nil
    do { _ = try client.OomClaim().create(vm(("machine_id", .int(1)), ("bootId", .string("x")), ("cgroup", .bool(true))), nil) } catch { err = error }
    XCTAssertEqual((err as? InstaboxError)?.code, "validate_failed",
      "expected validate_failed, got \(String(describing: err))")
  }

  // True when this SDK was generated with the named feature.
  static func hasFeature(_ name: String) -> Bool {
    gp(SdkConfig.makeConfig(), "feature").asMap?.entries[name] != nil
  }
}
