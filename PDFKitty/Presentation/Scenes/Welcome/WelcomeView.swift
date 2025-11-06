//
//  WelcomeView.swift
//  PDFKitty
//
//  Created by Сергей Богомолов on 03.11.2025.
//

import SwiftUI

struct WelcomeView: View {
    @Environment(\.managedObjectContext) private var ctx
    var body: some View {
        VStack(spacing: 16) {
            Text("PDFKitty").font(.largeTitle).bold()
            Text("Создавай PDF из фото, смотри, шарь, удаляй и объединяй.").multilineTextAlignment(.center)
            NavigationLink("Перейти к документам") {
                DocumentListView(vm: .init(context: ctx))
            }
            .buttonStyle(.borderedProminent)
        }.padding()
    }
}
