// machine_secret entity test (generated from the API model).

import XCTest

@testable import InstaboxSdk

final class MachineSecretEntityTest: XCTestCase {
  func testInstance() {
    let sdk = InstaboxSDK.testSDK(nil, nil)
    let ent = sdk.MachineSecret()
    XCTAssertEqual(ent.getName(), "machine_secret")
  }

  func testFreed() throws {
    struct Held { weak var ent: InstaboxEntityBase? }
    let sdk = InstaboxSDK.testSDK(vm(("entity", .map(vm(("machine_secret", .map(vm(
      ("f1", .map(vm(("id", .string("f1"))))),
      ("f2", .map(vm(("id", .string("f2")))))))))))), nil)

    var made = Held()
    do {
      let ent = sdk.MachineSecret()
      made.ent = ent
    }
    XCTAssertNil(made.ent, "an entity the caller let go outlived its scope")

    var ran = Held()
    do {
      let ent = sdk.MachineSecret()
      ran.ent = ent
      _ = try? ent.load(vm(("machine_id", .string("route101"))), nil)
    }
    XCTAssertNil(ran.ent, "an entity that ran load outlived its scope")
  }

  // An invalid request fails with validate's own error, before it is sent.
  func testValidate() throws {
    try XCTSkipUnless(MachineSecretEntityTest.hasFeature("validate"), "feature not present in this SDK: validate")
    let client = InstaboxSDK.testSDK(nil, vm(("feature", .map(vm(("validate", .map(vm(("active", .bool(true))))))))))
    var err: Error? = nil
    do { _ = try client.MachineSecret().load(vm(("machine_id", .int(1))), nil) } catch { err = error }
    XCTAssertEqual((err as? InstaboxError)?.code, "validate_failed",
      "expected validate_failed, got \(String(describing: err))")
  }

  // True when this SDK was generated with the named feature.
  static func hasFeature(_ name: String) -> Bool {
    gp(SdkConfig.makeConfig(), "feature").asMap?.entries[name] != nil
  }
}
