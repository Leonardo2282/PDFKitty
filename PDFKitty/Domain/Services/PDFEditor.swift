//
//  PDFEditor.swift
//  PDFKitty
//
//  Created by Сергей Богомолов on 06.11.2025.
//

import UIKit
import PDFKit

enum PDFEditor {

    /// Добавить в документ новую пустую страницу с текстом (как PDFAnnotation FreeText).
    static func appendPageWith(text: String,
                               font: UIFont = .systemFont(ofSize: 18, weight: .regular),
                               pageSize: CGSize = CGSize(width: 595, height: 842), // A4 @72dpi
                               to pdf: PDFDocument) {
        let renderer = UIGraphicsImageRenderer(size: pageSize)
        let img = renderer.image { ctx in
            UIColor.white.setFill()
            ctx.fill(CGRect(origin: .zero, size: pageSize))
        }
        let page = PDFPage(image: img)!
        pdf.insert(page, at: pdf.pageCount)

        let margin: CGFloat = 32
        let rect = CGRect(x: margin, y: margin, width: pageSize.width - 2*margin, height: pageSize.height - 2*margin)
        let annotation = PDFAnnotation(bounds: rect, forType: .freeText, withProperties: nil)
        annotation.font = font
        annotation.color = .clear                   // фон прозрачен
        annotation.fontColor = .black
        annotation.contents = text
        annotation.alignment = .left
        page.addAnnotation(annotation)
    }

    /// Поворот страницы на кратные 90 градусов.
    static func rotate(page: PDFPage, by90deg steps: Int = 1) {
        let step = ((steps % 4) + 4) % 4
        page.rotation = (page.rotation + step * 90) % 360
    }

    /// Извлечь выбранные страницы в новый PDFDocument.
    static func extractPages(from pdf: PDFDocument, indices: [Int]) -> PDFDocument {
        let out = PDFDocument()
        var to = 0
        indices.sorted().forEach { i in
            if let p = pdf.page(at: i) {
                out.insert(p, at: to); to += 1
            }
        }
        return out
    }
}
