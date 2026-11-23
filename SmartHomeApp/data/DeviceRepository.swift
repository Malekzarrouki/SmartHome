//
//  DeviceRepository.swift
//  SmartHomeApp
//
//  Created by Malek  Zarrouki on 23/11/2026.
//

import Foundation
import Combine

protocol DeviceRepository: ObservableObject {
    var devices: [Device] { get }
}

