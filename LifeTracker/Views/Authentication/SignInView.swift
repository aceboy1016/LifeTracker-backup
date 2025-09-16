import SwiftUI

struct SignInView: View {
    @EnvironmentObject var authService: AuthenticationService
    @Environment(\.dismiss) private var dismiss
    
    @State private var email = ""
    @State private var password = ""
    @State private var showingForgotPassword = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // ヘッダー
                VStack(spacing: 8) {
                    Text("ログイン")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("アカウントにサインイン")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.top, 20)
                
                // フォーム
                VStack(spacing: 16) {
                    // メールアドレス
                    VStack(alignment: .leading, spacing: 4) {
                        Text("メールアドレス")
                            .font(.caption)
                            .fontWeight(.semibold)
                        
                        TextField("メールアドレスを入力", text: $email)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                            .autocorrectionDisabled()
                    }
                    
                    // パスワード
                    VStack(alignment: .leading, spacing: 4) {
                        Text("パスワード")
                            .font(.caption)
                            .fontWeight(.semibold)
                        
                        SecureField("パスワードを入力", text: $password)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                }
                .padding(.horizontal, 20)
                
                // エラーメッセージ
                if !authService.errorMessage.isEmpty {
                    Text(authService.errorMessage)
                        .foregroundColor(.red)
                        .font(.caption)
                        .padding(.horizontal, 20)
                }
                
                // ログインボタン
                Button(action: {
                    Task {
                        await authService.signIn(email: email, password: password)
                        if authService.isAuthenticated {
                            dismiss()
                        }
                    }
                }) {
                    if authService.isLoading {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            .frame(maxWidth: .infinity)
                            .padding()
                    } else {
                        Text("ログイン")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                }
                .background(Color.blue)
                .cornerRadius(10)
                .disabled(email.isEmpty || password.isEmpty || authService.isLoading)
                .padding(.horizontal, 20)
                
                // パスワードを忘れた場合
                Button("パスワードを忘れた場合") {
                    showingForgotPassword = true
                }
                .font(.caption)
                .foregroundColor(.blue)
                
                Spacer()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("キャンセル") {
                        dismiss()
                    }
                }
            }
        }
        .alert("パスワードリセット", isPresented: $showingForgotPassword) {
            TextField("メールアドレス", text: $email)
            Button("送信") {
                Task {
                    await authService.resetPassword(email: email)
                }
            }
            Button("キャンセル", role: .cancel) { }
        } message: {
            Text("パスワードリセット用のメールを送信します")
        }
    }
}

#Preview {
    SignInView()
        .environmentObject(AuthenticationService())
}