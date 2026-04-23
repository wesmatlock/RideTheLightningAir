import Testing
import Foundation
@testable import RideTheLightningAir

// MARK: - FlightStatus

struct FlightStatusTests {
    @Test func notCheckedIn_roundTrips() {
        let raw = FlightStatus.notCheckedIn.rawValue
        #expect(FlightStatus(rawValue: raw) == .notCheckedIn)
    }

    @Test func checkedIn_roundTrips() {
        let raw = FlightStatus.checkedIn.rawValue
        #expect(FlightStatus(rawValue: raw) == .checkedIn)
    }

    @Test func gateConfirmed_roundTrips() {
        let raw = FlightStatus.gateConfirmed.rawValue
        #expect(FlightStatus(rawValue: raw) == .gateConfirmed)
    }

    @Test func unknownRawValue_returnsNil() {
        #expect(FlightStatus(rawValue: "unknown") == nil)
    }

    @Test func displayLabels() {
        #expect(FlightStatus.notCheckedIn.displayLabel == "Not Checked In")
        #expect(FlightStatus.checkedIn.displayLabel == "Checked In ✓")
        #expect(FlightStatus.gateConfirmed.displayLabel == "Cleared ⚡️")
    }
}

// MARK: - FlightLiveStatus

struct FlightLiveStatusTests {
    @Test func boarding_roundTrips() throws {
        let encoded = try JSONEncoder().encode(FlightLiveStatus.boarding)
        let decoded = try JSONDecoder().decode(FlightLiveStatus.self, from: encoded)
        #expect(decoded == .boarding)
    }

    @Test func inFlight_roundTrips() throws {
        let encoded = try JSONEncoder().encode(FlightLiveStatus.inFlight)
        let decoded = try JSONDecoder().decode(FlightLiveStatus.self, from: encoded)
        #expect(decoded == .inFlight)
    }

    @Test func landed_roundTrips() throws {
        let encoded = try JSONEncoder().encode(FlightLiveStatus.landed)
        let decoded = try JSONDecoder().decode(FlightLiveStatus.self, from: encoded)
        #expect(decoded == .landed)
    }

    @Test func displayLabels() {
        #expect(FlightLiveStatus.boarding.displayLabel == "Boarding ✈️")
        #expect(FlightLiveStatus.inFlight.displayLabel == "In Flight ⚡️")
        #expect(FlightLiveStatus.landed.displayLabel == "Landed ✓")
    }
}

// MARK: - Flight mock

struct FlightMockTests {
    @Test func flightNumber() {
        #expect(Flight.mock.flightNumber == "RTL 1984")
    }

    @Test func route() {
        #expect(Flight.mock.origin == "SFO")
        #expect(Flight.mock.destination == "JFK")
    }

    @Test func gate() {
        #expect(Flight.mock.gate == "M72")
    }

    @Test func departureTime_isLate() {
        var cal = Calendar(identifier: .gregorian)
        cal.timeZone = TimeZone(identifier: "America/Los_Angeles")!
        let components = cal.dateComponents([.hour, .minute], from: Flight.mock.departureTime)
        #expect(components.hour == 23)
        #expect(components.minute == 59)
    }
}

// MARK: - FlightAttributes.ContentState

struct FlightAttributesContentStateTests {
    @Test func contentState_roundTrips() throws {
        let departure = Date(timeIntervalSince1970: 1_000_000)
        let arrival = departure.addingTimeInterval(5.5 * 3600)
        let state = FlightAttributes.ContentState(
            status: .boarding,
            departureTime: departure,
            estimatedArrival: arrival
        )

        let encoded = try JSONEncoder().encode(state)
        let decoded = try JSONDecoder().decode(FlightAttributes.ContentState.self, from: encoded)

        #expect(decoded.status == .boarding)
        #expect(abs(decoded.departureTime.timeIntervalSince(departure)) < 0.001)
        #expect(abs(decoded.estimatedArrival.timeIntervalSince(arrival)) < 0.001)
    }
}
