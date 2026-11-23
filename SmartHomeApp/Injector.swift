//
//  Injector.swift
//  SmartHomeApp
//
//  Created by Malek  Zarrouki on 23/11/2026.
//


import Foundation

class Injector {
    static let deviceRepository: DeviceRepository =
        DeviceRepositoryDummyImpl()
}
