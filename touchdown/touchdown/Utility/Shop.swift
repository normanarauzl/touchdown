//
//  Shop.swift
//  touchdown
//
//  Created by Norman Arauz on 4/1/25.
//

import Foundation

class Shop: ObservableObject {
  @Published var showingProduct: Bool = false
  @Published var selectedProduct: Product?
}
