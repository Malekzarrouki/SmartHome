//
//  Device.swift
//  SmartHomeApp
//
//  Created by Malek  Zarrouki on 16/11/2026.
//



import Foundation

enum Room {
    case kitchen
    case livingRoom
    case bathroom
    case bedroom
}
enum DeviceType {
    case lamp
    case shutter
    case heating
}
struct Device: Identifiable {
    let id: Int
    let room: Room
    let type: DeviceType
    let number: Int?

    var isOn: Bool
    var isOutOfOrder: Bool
    var setting: Double
    var power: Double
}

