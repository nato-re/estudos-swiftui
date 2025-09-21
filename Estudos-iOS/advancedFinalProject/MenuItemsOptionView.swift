//
//  SwiftUIView.swift
//  Estudos-iOS
//
//  Created by nato on 25/07/25.
//

import SwiftUI
enum SortBy: String, CaseIterable {
    case popular = "Most Popular"
    case price = "Price $-$$$"
    case alphabetic = "A-Z"
}
struct MenuItemsOptionView: View {
    var body: some View {
        Section(header: Text("SELECTED CATEGORIES")){
            List{
                ForEach(MenuCategory.allCases, id: \.self){
                    category in
                    Text(category.rawValue)
                }
            }
        }
        Section(header: Text("SORT BY")){
            List {
                ForEach(SortBy.allCases, id: \.self){
                    sort in
                    Text(sort.rawValue)
                }
            }
        }.navigationTitle(Text("Filter"))
    }
}

#Preview {
    MenuItemsOptionView()
}
