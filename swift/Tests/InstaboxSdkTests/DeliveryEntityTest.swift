// delivery entity test (generated from the API model).

import XCTest

@testable import InstaboxSdk

final class DeliveryEntityTest: XCTestCase {
  func testInstance() {
    let sdk = InstaboxSDK.testSDK(nil, nil)
    let ent = sdk.Delivery()
    XCTAssertEqual(ent.getName(), "delivery")
  }

  func testFreed() throws {
    struct Held { weak var ent: InstaboxEntityBase? }
    let sdk = InstaboxSDK.testSDK(vm(("entity", .map(vm(("delivery", .map(vm(
      ("f1", .map(vm(("id", .string("f1"))))),
      ("f2", .map(vm(("id", .string("f2")))))))))))), nil)

    var made = Held()
    do {
      let ent = sdk.Delivery()
      made.ent = ent
    }
    XCTAssertNil(made.ent, "an entity the caller let go outlived its scope")

    var ran = Held()
    var items: [Held] = []
    do {
      let ent = sdk.Delivery()
      ran.ent = ent
      let out = try? ent.list(vm(("org_id", .string("route101")), ("webhook_id", .string("route102"))), nil)
      items = (out?.asList?.items ?? []).map { Held(ent: $0.asNative as? InstaboxEntityBase) }
    }
    XCTAssertNil(ran.ent, "an entity that ran list outlived its scope")
    XCTAssertTrue(items.allSatisfy { nil == $0.ent }, "an entity list made outlived its scope")
  }

  // An invalid request fails with validate's own error, before it is sent.
  func testValidate() throws {
    try XCTSkipUnless(DeliveryEntityTest.hasFeature("validate"), "feature not present in this SDK: validate")
    let client = InstaboxSDK.testSDK(nil, vm(("feature", .map(vm(("validate", .map(vm(("active", .bool(true))))))))))
    var err: Error? = nil
    do { _ = try client.Delivery().list(vm(("org_id", .int(1)), ("webhook_id", .string("x"))), nil) } catch { err = error }
    XCTAssertEqual((err as? InstaboxError)?.code, "validate_failed",
      "expected validate_failed, got \(String(describing: err))")
  }

  // True when this SDK was generated with the named feature.
  static func hasFeature(_ name: String) -> Bool {
    gp(SdkConfig.makeConfig(), "feature").asMap?.entries[name] != nil
  }
}
