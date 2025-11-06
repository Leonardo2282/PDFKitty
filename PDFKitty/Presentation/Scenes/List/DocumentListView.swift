//
//  DocumentListView.swift
//  PDFKitty
//
//  Created by Сергей Богомолов on 03.11.2025.
//

import SwiftUI

struct DocumentListView: View {
    @StateObject var vm: DocumentListViewModel
    @State private var selectedToMerge: PDFDocumentItem?

    var body: some View {
        List {
            ForEach(vm.items) { item in
                NavigationLink {
                    ReaderView(vm: .init(item: item))
                } label: {
                    HStack {
                        Image(uiImage: item.thumbnail ?? UIImage()).resizable().frame(width: 48, height: 64).cornerRadius(6)
                        VStack(alignment: .leading) {
                            Text(item.name).font(.headline)
                            Text("\(item.ext.uppercased()) • \(item.createdAt.formatted(date: .abbreviated, time: .shortened))")
                                .font(.subheadline).foregroundColor(.secondary)
                        }
                        Spacer()
                    }
                }
                .contextMenu {
                    Button("Поделиться") { vm.shareItem = item }
                    Button(role: .destructive) { vm.delete(item) } label: { Text("Удалить") }
                    Button("Объединить с...") { selectedToMerge = item }
                }
            }
        }
        .navigationTitle("Документы")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button { vm.showingPicker = true } label: { Image(systemName: "plus") }
            }
        }
        .sheet(isPresented: $vm.showingPicker) {
            ImagePicker { images in vm.createFrom(images: images) }
        }
        .sheet(item: $vm.shareItem) { item in
            ActivityView(items: [item.url])
        }
        .confirmationDialog("Выбери второй документ", isPresented: Binding(get: { selectedToMerge != nil }, set: { if !$0 { selectedToMerge = nil } })) {
            ForEach(vm.items) { other in
                if let first = selectedToMerge, other.id != first.id {
                    Button(other.name) { vm.merge(first, with: other); selectedToMerge = nil }
                }
            }
            Button("Отмена", role: .cancel) {}
        }
    }
}
