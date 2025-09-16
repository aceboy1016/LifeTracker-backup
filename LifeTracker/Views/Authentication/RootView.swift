import SwiftUI

struct RootView: View {
    @EnvironmentObject var authService: AuthenticationService
    
    var body: some View {
        Group {
            if authService.isAuthenticated {
                ContentView()
            } else {
                AuthenticationView()
            }
        }
    }
}

#Preview {
    RootView()
        .environmentObject(AuthenticationService())
}