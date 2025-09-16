import SwiftUI

struct AuthenticationView: View {
    @EnvironmentObject var authService: AuthenticationService
    @State private var showingSignUp = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 30) {
                // ロゴ・タイトル部分
                VStack(spacing: 16) {
                    Image(systemName: "clock.arrow.circlepath")
                        .font(.system(size: 80))
                        .foregroundColor(.blue)
                    
                    Text("LifeTracker")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("最後にいつ、何をしたかを記録")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.top, 60)
                
                Spacer()
                
                // 認証ボタン
                VStack(spacing: 16) {
                    Button(action: {
                        showingSignUp = false
                    }) {
                        Text("ログイン")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(10)
                    }
                    
                    Button(action: {
                        showingSignUp = true
                    }) {
                        Text("新規登録")
                            .font(.headline)
                            .foregroundColor(.blue)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue.opacity(0.1))
                            .cornerRadius(10)
                    }
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 100)
                
                Spacer()
            }
            .navigationBarHidden(true)
        }
        .sheet(isPresented: Binding(
            get: { showingSignUp != nil },
            set: { if !$0 { showingSignUp = false } }
        )) {
            if showingSignUp {
                SignUpView()
            } else {
                SignInView()
            }
        }
    }
}

#Preview {
    AuthenticationView()
        .environmentObject(AuthenticationService())
}