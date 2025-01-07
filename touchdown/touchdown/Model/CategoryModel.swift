//
//  CategoryModel.swift
//  touchdown
//
//  Created by Norman Arauz on 4/1/25.
//

import Foundation

struct Category: Codable, Identifiable {
  let id: Int
  let name: String
  let image: String
}
