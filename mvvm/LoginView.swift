import SwiftUI
import Combine

class LoginViewModel: ObservableObject {
  @Binding var showLogin: Bool
  @Binding var showQuote: Bool
  @Binding var namaUser: String
  
  @Published var email = ""
  @Published var password = ""
  
  init(showLogin: Binding<Bool>, showQuote: Binding<Bool>, namaUser: Binding<String>) {
    _showLogin = showLogin
    _showQuote = showQuote
    _namaUser = namaUser
  }
  
  func signIn() {
    showLogin = false
    showQuote = true
  }
  
  func goBack() {
    showLogin = false
  }
}

struct LoginView: View {
  @ObservedObject var vm: LoginViewModel
  
  var body: some View {
    VStack(spacing: 20) {
      Spacer()
      
      Text("Login")
        .font(.title2)
        .fontWeight(.bold)
      
      TextField("Nama Anda", text: $vm.namaUser)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(8)
        .autocapitalization(.words)
        .padding(.horizontal, 40)
      
      TextField("Email", text: $vm.email)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(8)
        .keyboardType(.emailAddress)
        .padding(.horizontal, 40)
      
      SecureField("Password", text: $vm.password)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(8)
        .padding(.horizontal, 40)
      
      Button("Mazukkk") {
        vm.signIn()
      }
      .padding()
      .frame(maxWidth: .infinity)
      .background(Color.pink)
      .foregroundColor(.white)
      .cornerRadius(10)
      .padding(.horizontal, 40)
      
      Button("Kembali") {
        vm.goBack()
      }
      .foregroundColor(.gray)
      .padding(.top, 10)
      
      Spacer()
    }
  }
}

#Preview {
  LoginView(vm: LoginViewModel(showLogin: .constant(true), showQuote: .constant(false), namaUser: .constant("")))
}
