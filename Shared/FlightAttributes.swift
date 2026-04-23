import Foundation
import ActivityKit

struct FlightAttributes: ActivityAttributes {
    let flightNumber: String
    let origin: String
    let destination: String
    let gate: String

    public struct ContentState: Codable, Hashable {
        var status: FlightLiveStatus
        var departureTime: Date
        var estimatedArrival: Date
    }
}

enum FlightLiveStatus: String, Codable, Hashable {
    case boarding
    case inFlight
    case landed

    var displayLabel: String {
        switch self {
        case .boarding:  return "Boarding ✈️"
        case .inFlight:  return "In Flight ⚡️"
        case .landed:    return "Landed ✓"
        }
    }
}
