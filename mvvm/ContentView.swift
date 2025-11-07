import SwiftUI
import Combine

class ContentViewModel: ObservableObject {
  @Published var showLogin = false
  @Published var showQuote = false
  @Published var namaUser = ""
}

struct ContentView: View {
  @StateObject private var vm = ContentViewModel()
  
  var body: some View {
    ZStack {
      if vm.showQuote {
        QuoteView(vm: QuoteViewModel(showQuote: $vm.showQuote, showLogin: $vm.showLogin))
      } else if vm.showLogin {
        LoginView(vm: LoginViewModel(showLogin: $vm.showLogin, showQuote: $vm.showQuote, namaUser: $vm.namaUser))
      } else {
        OnboardingView(vm: OnboardingViewModel(showLogin: $vm.showLogin))
      }
    }
    .animation(.easeInOut, value: vm.showLogin)
    .animation(.easeInOut, value: vm.showQuote)
  }
}

#Preview {
  ContentView()
}
