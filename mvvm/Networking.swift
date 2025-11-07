import Foundation
import SwiftyJSON
import Alamofire

class Networking {
  func ambilData(sapire: @escaping ([Quote]) -> Void) {
    let url = "https://dummyjson.com/quotes"
    
    AF.request(url).responseData { response in
      switch response.result {
      case .success(let data):
        do {
          let json = try JSON(data: data)
          let quotes = json["quotes"].arrayValue.map {
            Quote(
              id: $0["id"].intValue,
              quote: $0["quote"].stringValue,
              author: $0["author"].stringValue
            )
          }
          sapire(quotes)
        } catch {
          print("❌ Gagal parsing JSON:", error.localizedDescription)
        }
        
      case .failure(let error):
        print("❌ Gagal ambil data:", error.localizedDescription)
      }
    }
  }
}
