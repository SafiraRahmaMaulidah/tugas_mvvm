import SwiftUI
import Combine

class QuoteViewModel: ObservableObject {
  @Binding var showQuote: Bool
  @Binding var showLogin: Bool
  var network = Networking()
  
  @Published var dataYangDiambil: [Quote] = []
  
  init(showQuote: Binding<Bool>, showLogin: Binding<Bool>) {
    _showQuote = showQuote
    _showLogin = showLogin
  }
  
  func ambilQuote() {
    network.ambilData { hasil in
      DispatchQueue.main.async {
        self.dataYangDiambil = hasil
      }
    }
  }
  
  func logout() {
    showQuote = false
    showLogin = false
  }
}

struct QuoteView: View {
  @ObservedObject var vm: QuoteViewModel
  
  var body: some View {
    NavigationStack {
      List(vm.dataYangDiambil, id: \.id) { item in
        //                NavigationLink(destination: DetailQuoteView(quote: item)) {
        //                    VStack(alignment: .leading, spacing: 6) {
        //                        Text("“\(item.quote)”")
        //                            .font(.body)
        //                        Text("- \(item.author)")
        //                            .font(.subheadline)
        //                            .foregroundColor(.gray)
        //                    }
        //                    .padding(.vertical, 4)
        //                }
        NavigationLink(destination: DetailQuoteView(vm: DetailQuoteViewModel(quote: item))) {
          VStack(alignment: .leading, spacing: 6) {
            Text("“\(item.quote)”")
              .font(.body)
            Text("- \(item.author)")
              .font(.subheadline)
              .foregroundColor(.gray)
          }
          .padding(.vertical, 4)
        }
        
      }
      .onAppear {
        vm.ambilQuote()
      }
      .navigationTitle("Quotes")
      .toolbar {
        Button("Logout") {
          vm.logout()
        }
        .foregroundColor(.pink)
      }
    }
  }
}

#Preview {
  QuoteView(vm: QuoteViewModel(showQuote: .constant(true), showLogin: .constant(false)))
}
