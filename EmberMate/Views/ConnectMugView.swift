//
//  ConnectMugView.swift
//  EmberMate
//
//  Created by Matthew Nitschke on 12/4/23.
//

import Foundation
import SwiftUI
import CoreBluetooth

struct ConnectMugView: View {
    @EnvironmentObject private var bluetoothManager: BluetoothManager
    @State private var selectedMug: CBPeripheral?

    var body: some View {
        VStack {
            Text("Connect a Device")
                .fontWeight(.medium)
                .font(.largeTitle)
            Spacer()
            if (bluetoothManager.peripherals.isEmpty) {
                VStack {
                    ProgressView("Searching")
                }
                    .padding(10)
                    .background(Color.black.opacity(0.29))
                    .cornerRadius(9)
            } else {
                SelectDeviceView()
            }
            Spacer()
            HStack {
                Spacer()
                Button(action: {
                    NSApp.terminate(nil)
                }) {
                    HStack(spacing: 4) {
                        Image(systemName: "power")
                            .font(.caption)
                        Text("Quit")
                            .font(.caption)
                    }
                }
                .buttonStyle(PlainButtonStyle())
                .opacity(0.7)
            }
        }.padding(20).frame(width: 350, height: 300)
        .background(LinearGradient(
            colors: [getColor(185, 135, 85), getColor(145, 75, 40)],
            startPoint: .top,
            endPoint: .bottom
        ))
        .environment(\.colorScheme, .dark) // Ignore OS level light mode, UI is designed for "dark" mode
    }
}

struct SelectDeviceView: View {
    @EnvironmentObject private var bluetoothManager: BluetoothManager
    @State private var selectedMug: CBPeripheral?

    var body: some View {
        HStack {
            ForEach(bluetoothManager.peripherals, id: \.self) { peripheral in
                Button(action: {
                    if selectedMug == nil {
                        selectedMug = peripheral
                        bluetoothManager.connect(peripheral: selectedMug!)
                    }
                }) {
                    VStack {
                        Spacer()

                        if selectedMug != nil {
                            ProgressView()
                        } else {
                            Image(systemName: "mug")
                                .font(.largeTitle)
                        }

                        Spacer()

                        Text(peripheral.name ?? "Unknown Device")
                            .font(.caption)
                    }
                    .padding(10)
                    .frame(width: 90, height: 90)
                    .background(Color.black.opacity(0.29))
                }
                .buttonStyle(.plain)
                .cornerRadius(9)
                }
        }


        Spacer()
    }
}
