import WidgetKit

struct FlightEntry: TimelineEntry {
    let date: Date
    let flight: Flight
    let status: FlightStatus
}
