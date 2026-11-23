//
//  HomeView.swift
//  SmartHomeApp
//
//  Created by Malek  Zarrouki on 23/11/2026.
//


import SwiftUI

struct HomeView: View {
    @StateObject var repository = Injector.deviceRepository

    var body: some View {
        List {
                    RoomView(room: .kitchen,devices: $repository.devices)

                    RoomView(room: .livingRoom,devices: $repository.devices
                    )

                    RoomView(room: .bathroom,devices: $repository.devices
                    )

                    RoomView(room: .bedroom,devices: $repository.devices
                    )
        }
    }
}

#Preview {
    HomeView()
}
