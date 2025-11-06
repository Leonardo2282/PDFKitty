//
//  ReaderViewModel.swift
//  PDFKitty
//
//  Created by Сергей Богомолов on 04.11.2025.
//

import SwiftUI
import PDFKit

final class ReaderViewModel: ObservableObject {
    @Published var pdf: PDFDocument?
    let item: PDFDocumentItem
    init(item: PDFDocumentItem) {
        self.item = item
        self.reload()
    }
    
    func reload() {
        let url = FileStorage.docsDir.appendingPathComponent(item.url.lastPathComponent)
        self.pdf = PDFDocument(url: url)
    }
    
}
