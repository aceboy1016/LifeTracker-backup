import SwiftUI

struct SignUpView: View {
    @EnvironmentObject var authService: AuthenticationService
    @Environment(\.dismiss) private var dismiss
    
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    
    private var isValidForm: Bool {
        !email.isEmpty &&
        !password.isEmpty &&
        !confirmPassword.isEmpty &&
        password.count >= 6 &&
        password == confirmPassword &&
        email.contains("@")
    }
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // ヘッダー
                VStack(spacing: 8) {
                    Text("新規登録")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("アカウントを作成")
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
                        Text("パスワード（6文字以上）")
                            .font(.caption)
                            .fontWeight(.semibold)
                        
                        SecureField("パスワードを入力", text: $password)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                    
                    // パスワード確認
                    VStack(alignment: .leading, spacing: 4) {
                        Text("パスワード確認")
                            .font(.caption)
                            .fontWeight(.semibold)
                        
                        SecureField("パスワードを再入力", text: $confirmPassword)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                        
                        if !confirmPassword.isEmpty && password != confirmPassword {
                            Text("パスワードが一致しません")
                                .font(.caption2)
                                .foregroundColor(.red)
                        }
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
                
                // 新規登録ボタン
                Button(action: {
                    Task {
                        await authService.signUp(email: email, password: password)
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
                        Text("アカウント作成")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                }
                .background(isValidForm ? Color.blue : Color.gray)
                .cornerRadius(10)
                .disabled(!isValidForm || authService.isLoading)
                .padding(.horizontal, 20)
                
                // 利用規約
                Text("アカウント作成により、利用規約に同意したものとみなします")
                    .font(.caption2)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 20)
                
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
    }
}

#Preview {
    SignUpView()
        .environmentObject(AuthenticationService())
}