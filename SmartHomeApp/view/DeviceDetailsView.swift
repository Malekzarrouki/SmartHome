//
//  DeviceDetailsView.swift
//  SmartHomeApp
//
//  Created by Malek  Zarrouki on 23/11/2026.
//


import SwiftUI

struct DeviceDetailsView: View {

    @Binding var device: Device

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            switch device.type {
            case .lamp:
                Text("Lamp")
                    .font(.headline)

                Section(header: Text("Power (lumens)").font(.headline)) {
                    TextField(
                        "Power",
                        value: $device.power,
                        format: .number
                    )
                    .keyboardType(.decimalPad)
                }

            case .shutter:
                Text("Shutter")
                    .font(.headline)

                Text("Opening: \(device.setting)%")

            case .heating:
                Text("Heating")
                    .font(.headline)

                Section(header: Text("Power (Watts)").font(.headline)) {
                    TextField(
                        "Power",
                        value: $device.power,
                        format: .number
                    )
                    .keyboardType(.decimalPad)
                }
            }
        }
        .frame(maxHeight: .infinity, alignment: .top)
        .padding()
        .navigationTitle("Device details")
    }
}

#Preview {
    DeviceDetailsView(
        device: .constant(Injector.deviceRepository.devices[0])
    )
}
