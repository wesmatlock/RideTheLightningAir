import XCTest
@testable import RideTheLightningAir

final class FlightStatusSerializationTests: XCTestCase {

    var testDefaults: UserDefaults!
    let testSuite = "group.net.insoc.rtlair.test"
    let statusKey = "flightStatus"

    override func setUp() {
        super.setUp()
        testDefaults = UserDefaults(suiteName: testSuite)!
        testDefaults.removePersistentDomain(forName: testSuite)
    }

    override func tearDown() {
        testDefaults.removePersistentDomain(forName: testSuite)
        super.tearDown()
    }

    func test_flightStatus_defaultsToNotCheckedIn() {
        let raw = testDefaults.string(forKey: statusKey)
        let status = FlightStatus(rawValue: raw ?? "") ?? .notCheckedIn
        XCTAssertEqual(status, .notCheckedIn)
    }

    func test_flightStatus_roundTrip_notCheckedIn() {
        testDefaults.set(FlightStatus.notCheckedIn.rawValue, forKey: statusKey)
        let raw = testDefaults.string(forKey: statusKey)!
        XCTAssertEqual(FlightStatus(rawValue: raw), .notCheckedIn)
    }

    func test_flightStatus_roundTrip_checkedIn() {
        testDefaults.set(FlightStatus.checkedIn.rawValue, forKey: statusKey)
        let raw = testDefaults.string(forKey: statusKey) ?? ""
        XCTAssertEqual(FlightStatus(rawValue: raw), .checkedIn)
    }

    func test_flightStatus_roundTrip_gateConfirmed() {
        testDefaults.set(FlightStatus.gateConfirmed.rawValue, forKey: statusKey)
        let raw = testDefaults.string(forKey: statusKey) ?? ""
        XCTAssertEqual(FlightStatus(rawValue: raw), .gateConfirmed)
    }

    func test_flightStatus_unknownRawValue_fallsBackToNotCheckedIn() {
        testDefaults.set("invalidValue", forKey: statusKey)
        let raw = testDefaults.string(forKey: statusKey) ?? ""
        let status = FlightStatus(rawValue: raw) ?? .notCheckedIn
        XCTAssertEqual(status, .notCheckedIn)
    }

    func test_flightStatusDisplayLabel() {
        XCTAssertEqual(FlightStatus.notCheckedIn.displayLabel, "Not Checked In")
        XCTAssertEqual(FlightStatus.checkedIn.displayLabel, "Checked In ✓")
        XCTAssertEqual(FlightStatus.gateConfirmed.displayLabel, "Cleared ⚡️")
    }
}
