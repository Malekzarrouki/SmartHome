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
                Section(header: Text("Brightness").font(.headline)) {

                    Text("Level: \(device.setting)%")

                   
                    // Slider permet de regler la luminosite
                    Slider(value: $device.setting, in: 0...100)
                        .disabled(device.isOutOfOrder)
                }

                Section(header: Text("Power (lumens)").font(.headline)) {
                    TextField(
                        "Power",
                        value: $device.power,
                        format: .number
                    )
                    .keyboardType(.decimalPad)
                }

            case .shutter:
                Section(header: Text("Opening").font(.headline)) {

                    Text("Opening: \(device.setting)%")

                    Slider(value: $device.setting, in: 0...100)
                        .disabled(device.isOutOfOrder)
                }

            case .heating:
                Section(header: Text("Temperature").font(.headline)) {

                    Text("Temperature: \(device.setting) °C")

                    Slider(value: $device.setting, in: 0...25)
                        .disabled(device.isOutOfOrder)
                }

                Section(header: Text("Power (Watts)").font(.headline)) {
                    TextField(
                        "Power",
                        value: $device.power,
                        format: .number
                    )
                    .keyboardType(.decimalPad)
                }
            }

            Toggle(isOn: $device.isOutOfOrder) {
                Text("Out of order")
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
