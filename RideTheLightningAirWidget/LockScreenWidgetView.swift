import SwiftUI
import WidgetKit

struct LockScreenWidgetView: View {
    let entry: FlightEntry

    var body: some View {
        Text("⚡️ \(entry.flight.flightNumber) · \(entry.flight.origin)→\(entry.flight.destination) · Gate \(entry.flight.gate) · \(entry.status.displayLabel)")
            .font(.caption2)
            .minimumScaleFactor(0.6)
            .lineLimit(1)
    }
}
