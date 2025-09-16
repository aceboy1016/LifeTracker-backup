import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @EnvironmentObject var authService: AuthenticationService
    @Query(sort: \Event.lastExecutedDate, order: .reverse) private var events: [Event]
    @State private var showingAddEvent = false
    @State private var showingProfile = false
    
    var body: some View {
        NavigationView {
            List {
                if events.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "clock.arrow.circlepath")
                            .font(.system(size: 50))
                            .foregroundColor(.secondary)
                        
                        Text("まだイベントがありません")
                            .font(.title2)
                            .fontWeight(.medium)
                        
                        Text("右上の + ボタンから\n最初のイベントを追加しましょう")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 60)
                    .listRowSeparator(.hidden)
                } else {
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
            }
            .navigationTitle("LifeTracker")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        showingProfile = true
                    }) {
                        Image(systemName: "person.circle")
                    }
                }
                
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
            .sheet(isPresented: $showingProfile) {
                ProfileView()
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