import SwiftUI
import Combine

class DetailQuoteViewModel: ObservableObject {
  @Published var quote: Quote
  
  init(quote: Quote) {
    self.quote = quote
  }
}
struct DetailQuoteView: View {
  @ObservedObject var vm: DetailQuoteViewModel
  
  var body: some View {
    VStack(spacing: 20) {
      Text("“\(vm.quote.quote)”")
        .font(.title3)
        .multilineTextAlignment(.center)
        .padding()
      
      Text("- \(vm.quote.author)")
        .font(.subheadline)
        .foregroundColor(.gray)
      
      Spacer()
    }
    .padding()
    .navigationTitle("Detail Quote")
    .navigationBarTitleDisplayMode(.inline)
  }
}

#Preview {
  DetailQuoteView(vm: DetailQuoteViewModel(
    quote: Quote(id: 1, quote: "Contoh kutipan", author: "Anonim")
  ))
}
