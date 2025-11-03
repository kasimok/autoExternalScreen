//
//  ExternalScreenManager.swift
//  autoExternalScreen
//
//  Created by 0x67 on 2025-11-03.
//
import Combine

class ExternalScreenManager: ObservableObject {
    @Published var externalScreenConnected: Bool = false
    
    static let shared = ExternalScreenManager()
}
