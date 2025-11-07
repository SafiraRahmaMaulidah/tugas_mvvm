import SwiftUI
import Combine

class OnboardingViewModel: ObservableObject {
  @Binding var showLogin: Bool
  
  init(showLogin: Binding<Bool>) {
    _showLogin = showLogin
  }
  
  func goToLogin() {
    showLogin = true
  }
}

struct OnboardingView: View {
  @ObservedObject var vm: OnboardingViewModel
  
  var body: some View {
    VStack(spacing: 30) {
      Spacer()
      
      Image(systemName: "heart.text.square.fill")
        .resizable()
        .scaledToFit()
        .frame(width: 100)
        .foregroundColor(.pink)
      
      Text("Quotes Online")
        .font(.title2)
        .fontWeight(.semibold)
      
      Text("Cari Kata Kata Ngabzzzz??? Loginn Duluuu Atuhh")
        .font(.subheadline)
        .foregroundColor(.gray)
      
      
      
      Button("Klikk Sini") {
        vm.goToLogin()
      }
      .padding()
      .frame(maxWidth: .infinity)
      .background(Color.pink)
      .foregroundColor(.white)
      .cornerRadius(10)
      .padding(.horizontal, 40)
      
      Spacer()
    }
  }
}

#Preview {
  OnboardingView(vm: OnboardingViewModel(showLogin: .constant(false)))
}
