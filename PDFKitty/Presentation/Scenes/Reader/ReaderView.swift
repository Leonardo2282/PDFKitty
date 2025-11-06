//
//  ReaderView.swift
//  PDFKitty
//
//  Created by Сергей Богомолов on 03.11.2025.
//

import SwiftUI
import PDFKit

struct PDFKitView: UIViewRepresentable {
    let doc: PDFDocument?
    func makeUIView(context: Context) -> PDFView {
        let v = PDFView()
        v.autoScales = true
        v.displayMode = .singlePageContinuous
        v.displayDirection = .vertical
        v.document = doc
        return v
    }
    func updateUIView(_ uiView: PDFView, context: Context) { uiView.document = doc }
}

struct ReaderView: View {
    @StateObject var vm: ReaderViewModel
    var body: some View {
        PDFKitView(doc: vm.pdf)
            .navigationTitle(vm.item.name)
            .navigationBarTitleDisplayMode(.inline)
    }
}
