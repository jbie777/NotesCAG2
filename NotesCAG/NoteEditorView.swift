import SwiftUI
import SwiftData

struct NoteEditorView: View {
    @Environment(\.modelContext) private var modelContext
    @Bindable var note: Note

    var body: some View {
        Form {
            TextField("Title", text: $note.title)
                .font(.title2)
            TextEditor(text: $note.body)
                .frame(minHeight: 200)
        }
        .navigationTitle(note.title.isEmpty ? "New Note" : note.title)
        .navigationBarTitleDisplayMode(.inline)
        .onChange(of: note.title) { _ in save() }
        .onChange(of: note.body) { _ in save() }
        .onDisappear { save() }
    }

    private func save() {
        // Update timestamp when editing
        note.timestamp = Date()
        try? modelContext.save()
    }
}

#Preview {
    let container = try! ModelContainer(for: Note.self, configurations: .init(isStoredInMemoryOnly: true))
    let note = Note(title: "Sample", body: "Body text")
    return NoteEditorView(note: note)
        .modelContainer(container)
}
