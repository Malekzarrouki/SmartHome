//
//  RoomView.swift
//  SmartHomeApp
//
//  Created by Malek  Zarrouki on 23/11/2026.
//


import SwiftUI

struct RoomView: View {

    let room: Room
    let repository = Injector.deviceRepository

    var body: some View {
        VStack {

            switch room {
            case .kitchen:
                Text("Kitchen")
            case .livingRoom:
                Text("Living room")
            case .bathroom:
                Text("Bathroom")
            case .bedroom:
                Text("Bedroom")
            }

            List(repository.devices) { device in
                if device.room == room {
                    DeviceView(device: device)
                }
            }
        }
    }
}

#Preview {
    RoomView(room: .livingRoom)
}
