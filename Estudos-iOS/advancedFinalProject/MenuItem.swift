//
//  MenuItem.swift
//  Estudos-iOS
//
//  Created by nato on 25/07/25.
//
import Foundation

protocol MenuItemProtocol {
    var id: UUID { get }
    var price: Double { get }
    var title: String { get }
    var menuCategory: MenuCategory { get }
    var ordersCount: Int { get set }
    var ingredients: [Ingredient] { get set }
}

struct MenuItem: MenuItemProtocol, Identifiable {
    let id = UUID()
    let title: String
    let price: Double
    let menuCategory: MenuCategory
    var ingredients: [Ingredient]
    var ordersCount = 0
}
