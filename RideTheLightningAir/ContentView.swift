//
//  ContentView.swift
//  RideTheLightningAir
//
//  Created by Wesley Matlock on 4/2/26.
//

import SwiftUI
import WidgetKit

struct ContentView: View {
    @State private var status: FlightStatus = FlightStore.shared.status
    private let flight = Flight.mock

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 24) {
                HStack {
                    Text("⚡️ Ride the Lightning Air")
                        .font(.title2).bold()
                        .foregroundStyle(Color(red: 1.0, green: 0.85, blue: 0.0))
                    Spacer()
                }

                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text(flight.flightNumber)
                            .font(.title).bold()
                            .foregroundStyle(Color(red: 1.0, green: 0.85, blue: 0.0))
                        Spacer()
                        Text(status.displayLabel)
                            .font(.caption).bold()
                            .foregroundStyle(statusColor)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 4)
                            .background(statusColor.opacity(0.2))
                            .clipShape(Capsule())
                    }

                    HStack {
                        VStack(alignment: .leading) {
                            Text(flight.origin)
                                .font(.largeTitle).bold()
                                .foregroundStyle(.white)
                            Text("San Francisco")
                                .font(.caption)
                                .foregroundStyle(.gray)
                        }
                        Spacer()
                        Image(systemName: "airplane")
                            .foregroundStyle(Color(red: 1.0, green: 0.85, blue: 0.0))
                            .font(.title2)
                        Spacer()
                        VStack(alignment: .trailing) {
                            Text(flight.destination)
                                .font(.largeTitle).bold()
                                .foregroundStyle(.white)
                            Text("New York")
                                .font(.caption)
                                .foregroundStyle(.gray)
                        }
                    }

                    Divider().background(Color.gray.opacity(0.3))

                    HStack {
                        Label(
                            flight.departureTime.formatted(date: .omitted, time: .shortened),
                            systemImage: "clock"
                        )
                        Spacer()
                        Label("Gate \(flight.gate)", systemImage: "door.right.hand.open")
                    }
                    .font(.caption)
                    .foregroundStyle(.gray)
                }
                .padding()
                .background(Color(white: 0.1))
                .clipShape(RoundedRectangle(cornerRadius: 16))

                Spacer()

                // Reset button — demo only, not shown in blog screenshots
                Button("Reset Widget State") {
                    FlightStore.shared.status = .notCheckedIn
                    status = .notCheckedIn
                }
                .font(.caption)
                .foregroundStyle(.gray)
            }
            .padding()
        }
        .onAppear {
            status = FlightStore.shared.status
        }
    }

    private var statusColor: Color {
        switch status {
        case .notCheckedIn:  return .orange
        case .checkedIn:     return .green
        case .gateConfirmed: return Color(red: 1.0, green: 0.85, blue: 0.0)
        }
    }
}

#Preview {
    ContentView()
}
