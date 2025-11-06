//
//  FileStorage.swift
//  PDFKitty
//
//  Created by Сергей Богомолов on 04.11.2025.
//

import Foundation

enum FileStorage {
    static var docsDir: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
    }
    static func save(data: Data, fileName: String) throws -> URL {
        let url = docsDir.appendingPathComponent(fileName)
        try data.write(to: url, options: .atomic)
        return url
    }
    static func delete(at url: URL) throws {
        try FileManager.default.removeItem(at: url)
    }
}
