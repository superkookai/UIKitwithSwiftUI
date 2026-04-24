//
//  StockListScreen.swift
//  UIKitwithSwiftUI
//
//  Created by Mohammad Azam on 3/22/23.
//

import SwiftUI

struct Stock: Identifiable {
    let name: String
    let price: Double
    let id = UUID()
}


struct StockListScreen: View {
    
    let stocks = [Stock(name: "MSFT", price: 250),
                  Stock(name: "AAPL", price:140.56),
                  Stock(name: "TSLA", price: 450),
                  Stock(name: "AMZN", price: 120.00)]
    
    var body: some View {
        List(stocks) { stock in
            HStack {
                Text(stock.name)
                Spacer()
                Text(stock.price, format: .currency(code: "USD"))
            }
        }.navigationTitle("Stocks")
    }
}

struct StockListScreen_Previews: PreviewProvider {
    static var previews: some View {
        StockListScreen()
    }
}
