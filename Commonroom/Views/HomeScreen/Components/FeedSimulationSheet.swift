import SwiftUI

struct FeedSimulationSheet: View {
    @Bindable var settings: FeedSimulationSettings
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    ForEach(FeedSimulationPreset.allCases) { preset in
                        Button {
                            settings.applyPreset(preset)
                        } label: {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(preset.rawValue)
                                    .font(.subheadline.weight(.semibold))
                                    .foregroundStyle(.primary)
                                Text(preset.description)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.vertical, 2)
                        }
                    }
                } header: {
                    Text("Quick Scenarios")
                } footer: {
                    Text("Use these presets to reproduce known feed reliability issues locally using mock data.")
                }

                Section("Response Delays") {
                    VStack(alignment: .leading) {
                        HStack {
                            Text("Initial Load Delay")
                            Spacer()
                            Text(String(format: "%.2fs", settings.initialDelaySeconds))
                                .foregroundStyle(.secondary)
                                .monospacedDigit()
                        }
                        Slider(value: $settings.initialDelaySeconds, in: 0...3.0, step: 0.05)
                    }

                    VStack(alignment: .leading) {
                        HStack {
                            Text("Refresh Delay")
                            Spacer()
                            Text(String(format: "%.2fs", settings.refreshDelaySeconds))
                                .foregroundStyle(.secondary)
                                .monospacedDigit()
                        }
                        Slider(value: $settings.refreshDelaySeconds, in: 0...4.0, step: 0.05)
                    }

                    VStack(alignment: .leading) {
                        HStack {
                            Text("Pagination Delay")
                            Spacer()
                            Text(String(format: "%.2fs", settings.paginationDelaySeconds))
                                .foregroundStyle(.secondary)
                                .monospacedDigit()
                        }
                        Slider(value: $settings.paginationDelaySeconds, in: 0...4.0, step: 0.05)
                    }
                }

                Section("Pagination Overlap") {
                    Toggle("Include Overlapping Boundary Items", isOn: $settings.overlappingPageDataEnabled)

                    if settings.overlappingPageDataEnabled {
                        Stepper(
                            "Overlap Items: \(settings.overlapItemCount)",
                            value: $settings.overlapItemCount,
                            in: 1...4
                        )
                    }
                }

                Section {
                    Picker("Failure Mode", selection: $settings.failureMode) {
                        ForEach(FeedFailureMode.allCases) { mode in
                            Text(mode.rawValue).tag(mode)
                        }
                    }

                    Text(settings.failureMode.summary)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                } header: {
                    Text("Simulated Failures")
                }
            }
            .navigationTitle("Feed Simulation Lab")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}
