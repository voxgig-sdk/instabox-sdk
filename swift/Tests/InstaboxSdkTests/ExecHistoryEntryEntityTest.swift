// exec_history_entry entity test (generated from the API model).

import XCTest

@testable import InstaboxSdk

final class ExecHistoryEntryEntityTest: XCTestCase {
  func testInstance() {
    let sdk = InstaboxSDK.testSDK(nil, nil)
    let ent = sdk.ExecHistoryEntry()
    XCTAssertEqual(ent.getName(), "exec_history_entry")
  }

  func testFreed() throws {
    struct Held { weak var ent: InstaboxEntityBase? }
    let sdk = InstaboxSDK.testSDK(vm(("entity", .map(vm(("exec_history_entry", .map(vm(
      ("f1", .map(vm(("id", .string("f1"))))),
      ("f2", .map(vm(("id", .string("f2")))))))))))), nil)

    var made = Held()
    do {
      let ent = sdk.ExecHistoryEntry()
      made.ent = ent
    }
    XCTAssertNil(made.ent, "an entity the caller let go outlived its scope")

    var ran = Held()
    var items: [Held] = []
    do {
      let ent = sdk.ExecHistoryEntry()
      ran.ent = ent
      let out = try? ent.list(vm(("machine_id", .string("route101"))), nil)
      items = (out?.asList?.items ?? []).map { Held(ent: $0.asNative as? InstaboxEntityBase) }
    }
    XCTAssertNil(ran.ent, "an entity that ran list outlived its scope")
    XCTAssertTrue(items.allSatisfy { nil == $0.ent }, "an entity list made outlived its scope")
  }

  // An invalid request fails with validate's own error, before it is sent.
  func testValidate() throws {
    try XCTSkipUnless(ExecHistoryEntryEntityTest.hasFeature("validate"), "feature not present in this SDK: validate")
    let client = InstaboxSDK.testSDK(nil, vm(("feature", .map(vm(("validate", .map(vm(("active", .bool(true))))))))))
    var err: Error? = nil
    do { _ = try client.ExecHistoryEntry().list(vm(("machine_id", .int(1))), nil) } catch { err = error }
    XCTAssertEqual((err as? InstaboxError)?.code, "validate_failed",
      "expected validate_failed, got \(String(describing: err))")
  }

  // True when this SDK was generated with the named feature.
  static func hasFeature(_ name: String) -> Bool {
    gp(SdkConfig.makeConfig(), "feature").asMap?.entries[name] != nil
  }
}
