//
//  HomeView.swift
//  SmartHomeApp
//
//  Created by Malek  Zarrouki on 23/11/2026.
//


import SwiftUI

struct HomeView: View {
    @StateObject var repository = Injector.deviceRepository
    @State private var selectedFilter = "All"

    var selectedRoom: Room? {
        switch selectedFilter {
        case "Kitchen":
            return .kitchen
        case "Living room":
            return .livingRoom
        case "Bathroom":
            return .bathroom
        case "Bedroom":
            return .bedroom
        default:
            return nil
        }
    }

    var selectedType: DeviceType? {
        switch selectedFilter {
        case "Lamps":
            return .lamp
        case "Shutters":
            return .shutter
        case "Heatings":
            return .heating
        default:
            return nil
        }
    }
    var body: some View {
            List {
                //Ici j'ai utilisé Picker pour créer la liste deroulante
                Picker("Filter", selection: $selectedFilter) {
                    Text("All").tag("All")
                    Text("Kitchen").tag("Kitchen")
                    Text("Living room").tag("Living room")
                    Text("Bathroom").tag("Bathroom")
                    Text("Bedroom").tag("Bedroom")
                    Text("Lamps").tag("Lamps")
                    Text("Shutters").tag("Shutters")
                    Text("Heatings").tag("Heatings")
                }
                .navigationTitle("Smart Home")
                .pickerStyle(.menu)

                if selectedRoom == nil || selectedRoom == .kitchen {
                    RoomView(
                        room: .kitchen,
                        devices: $repository.devices,
                        typeFilter: selectedType
                    )
                }

                if selectedRoom == nil || selectedRoom == .livingRoom {
                    RoomView(
                        room: .livingRoom,
                        devices: $repository.devices,
                        typeFilter: selectedType
                    )
                }

                if selectedRoom == nil || selectedRoom == .bathroom {
                    RoomView(
                        room: .bathroom,
                        devices: $repository.devices,
                        typeFilter: selectedType
                    )
                }

                if selectedRoom == nil || selectedRoom == .bedroom {
                    RoomView(
                        room: .bedroom,
                        devices: $repository.devices,
                        typeFilter: selectedType
                    )
                }
            }
        }
    }
    
    #Preview {
    HomeView()
}
