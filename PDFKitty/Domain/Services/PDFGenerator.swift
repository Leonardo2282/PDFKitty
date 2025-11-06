//
//  PDFGenerator.swift
//  PDFKitty
//
//  Created by Сергей Богомолов on 04.11.2025.
//

import UIKit
import PDFKit

enum PDFGenerator {
    static func makePDF(from images: [UIImage], fileName: String) throws -> (data: Data, thumb: UIImage) {
        let pdf = PDFDocument()
        for (i, image) in images.enumerated() {
            let page = PDFPage(image: image)!
            pdf.insert(page, at: i)
        }
        guard let data = pdf.dataRepresentation() else { throw NSError(domain: "pdf", code: -1) }
        let thumb = Thumbnailer.makeThumbnail(from: pdf)
        return (data, thumb)
    }
}
