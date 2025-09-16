import SwiftUI

struct ContentView: View {
    @EnvironmentObject var authService: AuthenticationService
    @EnvironmentObject var firestoreService: FirestoreService
    @State private var showingAddEvent = false
    @State private var showingProfile = false
    
    var body: some View {
        NavigationView {
            List {
                if firestoreService.isLoading {
                    VStack(spacing: 16) {
                        ProgressView()
                        Text("データを読み込み中...")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 60)
                    .listRowSeparator(.hidden)
                } else if firestoreService.events.isEmpty {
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
                    ForEach(firestoreService.events) { event in
                        FirestoreEventRowView(event: event)
                            .swipeActions(edge: .trailing) {
                                Button("削除", role: .destructive) {
                                    Task {
                                        await firestoreService.deleteEvent(event)
                                    }
                                }
                            }
                            .swipeActions(edge: .leading) {
                                Button("実行") {
                                    Task {
                                        await firestoreService.markEventAsExecuted(event)
                                    }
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
                FirestoreAddEventView()
            }
            .sheet(isPresented: $showingProfile) {
                ProfileView()
            }
            .alert("エラー", isPresented: .constant(!firestoreService.errorMessage.isEmpty)) {
                Button("OK") {
                    firestoreService.clearError()
                }
            } message: {
                Text(firestoreService.errorMessage)
            }
            .onAppear {
                if let userId = authService.user?.uid {
                    firestoreService.setupEventListener(for: userId)
                }
            }
            .onChange(of: authService.user?.uid) { oldValue, newValue in
                if let userId = newValue {
                    firestoreService.setupEventListener(for: userId)
                } else {
                    firestoreService.stopListening()
                }
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AuthenticationService())
        .environmentObject(FirestoreService())
}