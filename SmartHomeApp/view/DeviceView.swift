//
//  DeviceView.swift
//  SmartHomeApp
//
//  Created by Malek  Zarrouki on 23/11/2026.
//


import SwiftUI

struct DeviceView: View {
    
    @Binding var device: Device
    
    var body: some View {
        HStack(spacing: 16) {
            
            
            switch device.type {
            case .lamp:
                Image("lightbulb_2")
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40, height: 40)
                    .foregroundStyle(device.isOutOfOrder ? Color.red : Color.primary)

            case .shutter:
                Image("blinds")
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40, height: 40)
                    .foregroundStyle(device.isOutOfOrder ? Color.red : Color.primary)

            case .heating:
                Image("nest_true_radiant")
                    .renderingMode(.template)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40, height: 40)
                    .foregroundStyle(device.isOutOfOrder ? Color.red : Color.primary)
            }
            // Ici j'ai utilisé resizable() et scaledToFit() pour reduire les images
            // et aussi puisque les images sont bllanches j'ai utiliser renderingMode(.template) pour modifier leur couleur et afficher en rouge les appareils en panne,
            VStack(alignment: .leading) {
                switch device.type {
                case .lamp:
                    Text("Lamp")
                case .shutter:
                    Text("Shutter")
                case .heating:
                    Text("Heating")
                }
                
                if let number = device.number {
                    Text("N° \(number)")
                }
            
                if device.isOutOfOrder {
                    Text("Out of order")
                        .foregroundStyle(.red)
                }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        
        Button(device.isOn ? "On" : "Off") {
            device.isOn = !device.isOn
        }
        .buttonStyle(.bordered)
        .disabled(device.isOutOfOrder)
        
        NavigationLink(
            destination: DeviceDetailsView(device: $device)
        ) {
            Text("Details")
        }

    }.padding()
    }
}

#Preview {
    DeviceView(device: .constant(Injector.deviceRepository.devices[0])
    )
}

