import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Event.lastExecutedDate, order: .reverse) private var events: [Event]
    @State private var showingAddEvent = false
    
    var body: some View {
        NavigationView {
            List {
                ForEach(events) { event in
                    EventRowView(event: event)
                        .swipeActions(edge: .trailing) {
                            Button("削除", role: .destructive) {
                                deleteEvent(event)
                            }
                        }
                        .swipeActions(edge: .leading) {
                            Button("実行") {
                                markEventAsExecuted(event)
                            }
                            .tint(.green)
                        }
                }
            }
            .navigationTitle("LifeTracker")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingAddEvent = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddEvent) {
                AddEventView()
            }
        }
    }
    
    private func markEventAsExecuted(_ event: Event) {
        event.lastExecutedDate = Date()
        try? modelContext.save()
    }
    
    private func deleteEvent(_ event: Event) {
        modelContext.delete(event)
        try? modelContext.save()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Event.self, inMemory: true)
}