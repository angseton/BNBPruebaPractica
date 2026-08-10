//
//  BNBPruebaPracticaApp.swift
//  BNBPruebaPractica
//
//  Created by Gaston Maspero on 10/08/2026.
//

import SwiftUI

@main
struct BNBPruebaPracticaApp: App {
    private let container = AppContainer()

    var body: some Scene {
        WindowGroup {
            RootView(container: container)
        }
    }
}
