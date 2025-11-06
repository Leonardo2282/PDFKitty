//
//  Thumbnailer.swift
//  PDFKitty
//
//  Created by Сергей Богомолов on 05.11.2025.
//

import UIKit
import PDFKit

enum Thumbnailer {
    static func makeThumbnail(from pdf: PDFDocument, size: CGSize = CGSize(width: 200, height: 260)) -> UIImage {
        guard let page = pdf.page(at: 0) else { return UIImage() }
        return page.thumbnail(of: size, for: .artBox)
    }
    
    static func makeThumbnail(from url: URL) -> UIImage? {
        guard let doc = PDFDocument(url: url) else { return nil }
        return makeThumbnail(from: doc)
    }
}
