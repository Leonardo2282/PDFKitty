//
//  PDFKittyApp.swift
//  PDFKitty
//
//  Created by Сергей Богомолов on 03.11.2025.
//

import SwiftUI

@main
struct PDFKittyApp: App {
    let persistence = PersistenceController.shared
    var body: some Scene {
        WindowGroup {
            NavigationView {
                WelcomeView()
            }
            .environment(\.managedObjectContext, persistence.container.viewContext)
        }
    }
}
