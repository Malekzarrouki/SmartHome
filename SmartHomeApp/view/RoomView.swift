//
//  RoomView.swift
//  SmartHomeApp
//
//  Created by Malek  Zarrouki on 23/11/2026.
//


import SwiftUI

struct RoomView: View {

    let room: Room
    @Binding var devices: [Device]
    let typeFilter: DeviceType?
    
    var body: some View {
        VStack (alignment: .leading, spacing: 16) {
            
            switch room {
            case .kitchen:
                Text("Kitchen").font(.headline)
                
            case.livingRoom:
                Text("Living room").font(.headline)
            case .bathroom:
                Text("Bathroom").font(.headline)
            case .bedroom:
                Text("Bedroom").font(.headline)
            }
            
            ForEach($devices) { $device in
                if device.room == room &&
                    (typeFilter == nil || device.type == typeFilter) {
                    DeviceView(device: $device)
                }
            } //Ici j'ai utilisé ForEach pour la repetition de la vue pour chaque element ce qui nous permet d'eviter les listes imbriqués
        }
        .padding()
    }
}

#Preview {
    RoomView(room: .kitchen,devices:.constant(Injector.deviceRepository.devices), typeFilter: nil)
}
