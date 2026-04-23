enum FlightStatus: String, Codable, Equatable {
    case notCheckedIn
    case checkedIn
    case gateConfirmed

    var displayLabel: String {
        switch self {
        case .notCheckedIn:  return "Not Checked In"
        case .checkedIn:     return "Checked In ✓"
        case .gateConfirmed: return "Cleared ⚡️"
        }
    }
}
