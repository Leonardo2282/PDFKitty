//
//  PDFMerger.swift
//  PDFKitty
//
//  Created by Сергей Богомолов on 04.11.2025.
//

import PDFKit

enum PDFMerger {
    static func merge(urls: [URL]) throws -> Data {
        let result = PDFDocument()
        var index = 0
        for url in urls {
            guard let doc = PDFDocument(url: url) else { continue }
            for i in 0..<doc.pageCount {
                if let page = doc.page(at: i) {
                    result.insert(page, at: index)
                    index += 1
                }
            }
        }
        guard let data = result.dataRepresentation() else { throw NSError(domain: "merge", code: -1) }
        return data
    }
}
