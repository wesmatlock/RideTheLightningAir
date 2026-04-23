import Foundation

struct Flight: Codable {
    let flightNumber: String
    let origin: String
    let destination: String
    let departureTime: Date
    let gate: String

    static let mock: Flight = {
        var cal = Calendar(identifier: .gregorian)
        cal.timeZone = TimeZone(identifier: "America/Los_Angeles")!
        var components = DateComponents()
        components.hour = 23
        components.minute = 59
        let departure = cal.date(from: components) ?? Date()
        return Flight(
            flightNumber: "RTL 1984",
            origin: "SFO",
            destination: "JFK",
            departureTime: departure,
            gate: "M72"
        )
    }()
}
