import SwiftUI
import ActivityKit

private let yellow = Color(red: 1.0, green: 0.85, blue: 0.0)

struct ContentView: View {
    @State private var widgetStatus: FlightStatus = FlightStore.shared.status
    @State private var manager = LiveActivityManager()
    private let flight = Flight.mock

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 24) {
                    header
                    flightCard
                    Divider().background(Color.gray.opacity(0.3))
                    widgetSection
                    Divider().background(Color.gray.opacity(0.3))
                    liveActivitySection
                }
                .padding()
            }
        }
        .onAppear { widgetStatus = FlightStore.shared.status }
    }

    private var header: some View {
        HStack {
            Text("⚡️ Ride the Lightning Air")
                .font(.title2).bold()
                .foregroundStyle(yellow)
            Spacer()
        }
    }

    private var flightCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(flight.flightNumber).font(.title).bold().foregroundStyle(yellow)
                Spacer()
                Text(widgetStatus.displayLabel)
                    .font(.caption).bold()
                    .padding(.horizontal, 10).padding(.vertical, 4)
                    .background(widgetStatusColor.opacity(0.2))
                    .foregroundStyle(widgetStatusColor)
                    .clipShape(Capsule())
            }
            HStack {
                VStack(alignment: .leading) {
                    Text(flight.origin).font(.largeTitle).bold().foregroundStyle(.white)
                    Text("San Francisco").font(.caption).foregroundStyle(.gray)
                }
                Spacer()
                Image(systemName: "airplane").foregroundStyle(yellow).font(.title2)
                Spacer()
                VStack(alignment: .trailing) {
                    Text(flight.destination).font(.largeTitle).bold().foregroundStyle(.white)
                    Text("New York").font(.caption).foregroundStyle(.gray)
                }
            }
            HStack {
                Label(flight.departureTime.formatted(date: .omitted, time: .shortened), systemImage: "clock")
                Spacer()
                Label("Gate \(flight.gate)", systemImage: "door.right.hand.open")
            }
            .font(.caption).foregroundStyle(.gray)
        }
        .padding()
        .background(Color(white: 0.1))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var widgetSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionLabel("Widget Controls")
            switch widgetStatus {
            case .notCheckedIn:
                actionButton("Check In", color: yellow) {
                    FlightStore.shared.status = .checkedIn
                    widgetStatus = .checkedIn
                }
            case .checkedIn:
                actionButton("Confirm Gate M72", color: yellow) {
                    FlightStore.shared.status = .gateConfirmed
                    widgetStatus = .gateConfirmed
                }
            case .gateConfirmed:
                Text("Gate confirmed — widget terminal state")
                    .font(.caption).foregroundStyle(.gray)
            }
            actionButton("Reset Widget", color: Color(white: 0.25)) {
                FlightStore.shared.status = .notCheckedIn
                widgetStatus = .notCheckedIn
            }
        }
    }

    private var liveActivitySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionLabel("Live Activity Controls")
            Text(manager.statusLabel)
                .font(.caption).foregroundStyle(.secondary)
            actionButton("Start Live Activity (Boarding)", color: yellow) {
                manager.start()
            }
            .disabled(manager.isActive)
            .opacity(manager.isActive ? 0.4 : 1.0)

            actionButton("Update: In Flight", color: Color(red: 0.3, green: 0.6, blue: 1.0)) {
                Task { await manager.update(status: .inFlight) }
            }
            .disabled(!manager.isActive)
            .opacity(manager.isActive ? 1.0 : 0.4)

            actionButton("Land + End", color: Color(red: 0.3, green: 0.8, blue: 0.4)) {
                Task { await manager.end() }
            }
            .disabled(!manager.isActive)
            .opacity(manager.isActive ? 1.0 : 0.4)
        }
    }

    private func sectionLabel(_ text: String) -> some View {
        Text(text)
            .font(.caption).bold()
            .foregroundStyle(.gray)
            .textCase(.uppercase)
    }

    private func actionButton(_ label: String, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(label)
                .font(.subheadline).bold()
                .foregroundStyle(.black)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(color)
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .buttonStyle(.plain)
    }

    private var widgetStatusColor: Color {
        switch widgetStatus {
        case .notCheckedIn: return .orange
        case .checkedIn: return .green
        case .gateConfirmed: return yellow
        }
    }
}

#Preview {
    ContentView()
}
