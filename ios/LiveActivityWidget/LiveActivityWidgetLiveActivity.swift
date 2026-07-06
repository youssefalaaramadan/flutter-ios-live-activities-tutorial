//
//  LiveActivityWidgetLiveActivity.swift
//  LiveActivityWidget
//
//  Created by Youssef Ramadan on 28/06/2026.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct LiveActivitiesAppAttributes: ActivityAttributes, Identifiable {
    public typealias LiveDeliveryData = ContentState

    public struct ContentState: Codable, Hashable {
        var appGroupId: String
    }

    var id = UUID()
}

extension LiveActivitiesAppAttributes {
    func prefixedKey(_ key: String) -> String {
        "\(id)_\(key)"
    }
}

struct RideProgressView: View {
    let progress: CGFloat
    let showLabels: Bool

    var body: some View {
        GeometryReader { geo in
            let width = geo.size.width
            let carX = max(12, min(width - 18, width * progress))

            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color.white.opacity(0.25))
                    .frame(height: 4)

                Capsule()
                    .fill(Color.green)
                    .frame(width: carX, height: 4)

                Circle()
                    .fill(Color.green)
                    .frame(width: 16, height: 16)
                    .offset(x: -2)

                Circle()
                    .stroke(Color.white, lineWidth: 3)
                    .frame(width: 16, height: 16)
                    .offset(x: width - 14)

                Image(systemName: "car.side.fill")
                    .font(.system(size: showLabels ? 28 : 18, weight: .bold))
                    .foregroundColor(.white)
                    .offset(x: carX - 14, y: showLabels ? -16 : -10)
            }
            .frame(height: showLabels ? 44 : 24)
        }
        .frame(height: showLabels ? 44 : 24)
    }
}

struct CounterLiveActivity: Widget {
    private let progress: CGFloat = 0.62
    private let eta = "3 min"
    private let distance = "900 m away"

    var body: some WidgetConfiguration {
        ActivityConfiguration(for: LiveActivitiesAppAttributes.self) { context in
            HStack(spacing: 18) {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Arriving in")
                        .font(.system(size: 16, weight: .medium))

                    Text(eta)
                        .font(.system(size: 38, weight: .bold))

                    Text(distance)
                        .font(.system(size: 15))
                        .foregroundColor(.white.opacity(0.65))
                }

                RideProgressView(progress: progress, showLabels: true)

                VStack(spacing: 4) {
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 46))

                    Text("4.8 ★")
                        .font(.system(size: 15, weight: .semibold))
                }
            }
            .foregroundColor(.white)
            .padding(18)
            .background(Color.black)

        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.center) {
                    HStack(spacing: 14) {
                        RideProgressView(progress: progress, showLabels: false)

                        Text(eta)
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.green)

                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 32))
                            .foregroundColor(.white)
                    }
                    .padding(.horizontal, 8)
                }
            } compactLeading: {
                Text(eta)
                    .font(.caption.bold())
                    .foregroundColor(.green)
            } compactTrailing: {
                Image(systemName: "car.side.fill")
                    .foregroundColor(.white)
            } minimal: {
                Image(systemName: "car.side.fill")
                    .foregroundColor(.white)
            }
        }
    }
}
