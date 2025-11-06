//
//  DocumentListViewModel.swift
//  PDFKitty
//
//  Created by Сергей Богомолов on 04.11.2025.
//

import SwiftUI
import CoreData

@MainActor
final class DocumentListViewModel: ObservableObject {
    @Published var items: [PDFDocumentItem] = []
    @Published var shareItem: PDFDocumentItem?
    @Published var showingPicker = false
    @Published var error: String?

    private let store: DocumentStore

    init(context: NSManagedObjectContext) {
        self.store = DocumentStore(ctx: context)
        refresh()
    }

    func refresh() {
        do { items = try store.fetchAll() } catch { self.error = error.localizedDescription }
    }

    func createFrom(images: [UIImage]) {
        Task {
            do {
                let out = try PDFGenerator.makePDF(from: images, fileName: "Scans")
                let item = try store.insert(name: "Document \(DateFormatter.localizedString(from: Date(), dateStyle: .short, timeStyle: .short))",
                                            data: out.data,
                                            thumbnail: out.thumb)
                items.insert(item, at: 0)
            } catch { self.error = error.localizedDescription }
        }
    }

    func delete(_ item: PDFDocumentItem) {
        do { try store.delete(item); items.removeAll { $0.id == item.id } }
        catch { self.error = error.localizedDescription }
    }

    func merge(_ a: PDFDocumentItem, with b: PDFDocumentItem) {
        Task {
            do {
                let data = try PDFMerger.merge(urls: [a.url, b.url])
                let thumb = Thumbnailer.makeThumbnail(from: a.url) ?? UIImage()
                let merged = try store.insert(name: "\(a.name)+\(b.name)", data: data, thumbnail: thumb)
                items.insert(merged, at: 0)
            } catch { self.error = error.localizedDescription }
        }
    }
}
