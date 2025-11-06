//
//  PDFDocumentItem.swift
//  PDFKitty
//
//  Created by Сергей Богомолов on 04.11.2025.
//

import UIKit

struct PDFDocumentItem: Identifiable, Equatable {
    let id: UUID
    var name: String
    var createdAt: Date
    var url: URL
    var thumbnail: UIImage?
    var ext: String { url.pathExtension.lowercased() }
}
