//
//  BluetoothLowEnergyError.swift
//  bluetooth_low_energy_darwin
//
//  Created by 闫守旺 on 2023/8/13.
//

import Foundation

enum BluetoothLowEnergyError: Error {
    case unknown
    case unsupported
    case illegalArgument
    case illegalState
}
