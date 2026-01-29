//
//  AppView.swift
//  EmberMate
//
//  Created by Matthew Nitschke on 12/3/23.
//

import Foundation
import SwiftUI

struct AppView: View {
    @EnvironmentObject private var bluetoothManager: BluetoothManager

    var body: some View {
        Group {
            switch bluetoothManager.state {
            case .connected: MugControlView()
            case .disconnected, .connecting: ConnectMugView()
            case .reConnecting:
                VStack(spacing: 12) {
                    Text("Device Lost, Searching...")
                    HStack {
                        Button(action: {
                            bluetoothManager.disconnect()
                        }) {
                            HStack(spacing: 4) {
                                Image(systemName: "wifi.slash")
                                    .font(.caption)
                                Text("Stop Searching")
                                    .font(.caption)
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                        .opacity(0.7)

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
                }
                .padding()
            }
        }
        .contextMenu {
            Button("Quit") {
                NSApp.terminate(nil)
            }
        }
    }
}
