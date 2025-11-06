//
//  PDFKittyApp.swift
//  PDFKitty
//
//  Created by Сергей Богомолов on 06.11.2025.
//

import SwiftUI

@main
struct PDFKittyApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
