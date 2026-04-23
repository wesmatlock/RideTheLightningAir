import SwiftUI
import ActivityKit
import WidgetKit

struct LockScreenLiveActivityView: View {
    let context: ActivityViewContext<FlightAttributes>

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text("⚡️ \(context.attributes.flightNumber)")
                    .font(.headline).bold()
                Spacer()
                Text(context.state.status.displayLabel)
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color.rtlYellow.opacity(0.2))
                    .clipShape(Capsule())
            }

            HStack {
                Text(context.attributes.origin).font(.title2).bold()
                Image(systemName: "arrow.right").foregroundStyle(.secondary)
                Text(context.attributes.destination).font(.title2).bold()
                Spacer()
                Text("Gate \(context.attributes.gate)").font(.caption).foregroundStyle(.secondary)
            }

            HStack {
                Text("Departs").font(.caption).foregroundStyle(.secondary)
                Text(context.state.departureTime, style: .time).font(.caption).bold()
                Spacer()
                Text("ETA").font(.caption).foregroundStyle(.secondary)
                Text(context.state.estimatedArrival, style: .time).font(.caption).bold()
            }
        }
        .padding()
        .foregroundStyle(.white)
    }
}
