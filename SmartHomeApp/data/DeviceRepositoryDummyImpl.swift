//
//  DeviceRepositoryDummyImpl.swift
//  SmartHomeApp
//
//  Created by Malek  Zarrouki on 23/11/2026.
//


import Foundation
import Combine
class DeviceRepositoryDummyImpl: DeviceRepository {

        @Published var devices = [
        
        // La cuisine
        Device(id: 0, room: .kitchen, type: .lamp, number: 1,
               isOn: false, isOutOfOrder: false,
               setting: 50, power: 800),

        Device(id: 1, room: .kitchen, type: .lamp, number: 2,
               isOn: false, isOutOfOrder: false,
               setting: 50, power: 800),

        Device(id: 2, room: .kitchen, type: .shutter, number: nil,
               isOn: false, isOutOfOrder: false,
               setting: 0, power: 0),

        Device(id: 3, room: .kitchen, type: .heating, number: nil,
               isOn: false, isOutOfOrder: false,
               setting: 20, power: 1500),

        // Le salon
        Device(id: 4, room: .livingRoom, type: .lamp, number: nil,
               isOn: false, isOutOfOrder: false,
               setting: 50, power: 800),

        Device(id: 5, room: .livingRoom, type: .shutter, number: 1,
               isOn: false, isOutOfOrder: true,
               setting: 0, power: 0),

        Device(id: 6, room: .livingRoom, type: .shutter, number: 2,
               isOn: false, isOutOfOrder: false,
               setting: 0, power: 0),

        Device(id: 7, room: .livingRoom, type: .heating, number: nil,
               isOn: false, isOutOfOrder: false,
               setting: 20, power: 1500),

        // La salle de bain
        
        Device(id: 8, room: .bathroom, type: .lamp, number: nil,
               isOn: false, isOutOfOrder: false,
               setting: 50, power: 800),

        Device(id: 9, room: .bathroom, type: .shutter, number: nil,
               isOn: false, isOutOfOrder: false,
               setting: 0, power: 0),

        Device(id: 10, room: .bathroom, type: .heating, number: nil,
               isOn: false, isOutOfOrder: false,
               setting: 20, power: 1500),

        // La chambre
        Device(id: 11, room: .bedroom, type: .lamp, number: nil,
               isOn: false, isOutOfOrder: false,
               setting: 50, power: 800),

        Device(id: 12, room: .bedroom, type: .shutter, number: nil,
               isOn: false, isOutOfOrder: false,
               setting: 0, power: 0),

        Device(id: 13, room: .bedroom, type: .heating, number: nil,
               isOn: false, isOutOfOrder: false,
               setting: 20, power: 1500)
    ]
}
