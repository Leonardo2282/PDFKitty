//
//  DocumentStore.swift
//  PDFKitty
//
//  Created by Сергей Богомолов on 03.11.2025.
//

import CoreData
import UIKit

final class DocumentStore {
    private let ctx: NSManagedObjectContext
    init(ctx: NSManagedObjectContext) { self.ctx = ctx }

    func fetchAll() throws -> [PDFDocumentItem] {
        let req = NSFetchRequest<DocumentEntity>(entityName: "DocumentEntity")
        req.sortDescriptors = [NSSortDescriptor(key: "createdAt", ascending: false)]
        return try ctx.fetch(req).compactMap { e in
            guard let id = e.id, let name = e.name, let createdAt = e.createdAt, let urlStr = e.fileURL, let url = URL(string: urlStr) else { return nil }
            let thumb = e.thumbnail.flatMap { UIImage(data: $0) }
            return PDFDocumentItem(id: id, name: name, createdAt: createdAt, url: url, thumbnail: thumb)
        }
    }

    func insert(name: String, data: Data, thumbnail: UIImage) throws -> PDFDocumentItem {
        let id = UUID()
        let fileName = "\(id.uuidString).pdf"
        let url = try FileStorage.save(data: data, fileName: fileName)

        let e = DocumentEntity(context: ctx)
        e.id = id
        e.name = name
        e.createdAt = Date()
        e.fileURL = url.absoluteString
        e.ext = "pdf"
        e.thumbnail = thumbnail.jpegData(compressionQuality: 0.8)

        try ctx.save()
        return PDFDocumentItem(id: id, name: name, createdAt: e.createdAt!, url: url, thumbnail: thumbnail)
    }

    func delete(_ item: PDFDocumentItem) throws {
        let req = NSFetchRequest<DocumentEntity>(entityName: "DocumentEntity")
        req.predicate = NSPredicate(format: "id == %@", item.id as CVarArg)
        if let e = try ctx.fetch(req).first {
            if let urlStr = e.fileURL, let url = URL(string: urlStr) { try? FileStorage.delete(at: url) }
            ctx.delete(e)
            try ctx.save()
        }
    }

    func updateThumbnail(for item: PDFDocumentItem, image: UIImage) throws {
        let req = NSFetchRequest<DocumentEntity>(entityName: "DocumentEntity")
        req.predicate = NSPredicate(format: "id == %@", item.id as CVarArg)
        if let e = try ctx.fetch(req).first {
            e.thumbnail = image.jpegData(compressionQuality: 0.8)
            try ctx.save()
        }
    }
}
