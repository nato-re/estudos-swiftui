//
//  MenuItemsView.swift
//  Estudos-iOS
//
//  Created by nato on 25/07/25.
//

import SwiftUI

struct MenuItemCell: View {
    let menuItem: MenuItem
    var body: some View {
        NavigationLink(destination: MenuItemDetailsView(menuItem: menuItem)) {
            VStack{
                Rectangle()
                    .frame(width: 100, height: 100)
                Text(menuItem.title)
                    .font(.body)
            }
        }.foregroundStyle(.black)
    }
}
struct MenuItemSection: View {
    let menuItems: [MenuItem]
    let title: String
    var body: some View {
        Text(title).font(.title2)
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 150))], spacing: 16) {
            ForEach(menuItems) {
                MenuItemCell(menuItem: $0)
            }
        }
    }
}

struct MenuItemsView: View {
    @ObservedObject var menuItemsModel = MenuViewModel()
    @State private var showingOptions = false

    var body: some View {
        NavigationView {
            ScrollView {
                MenuItemSection(
                    menuItems: menuItemsModel.foodMenuItems,
                    title: "Food"
                )
                MenuItemSection(
                    menuItems: menuItemsModel.drinkMenuItems,
                    title: "Drinks"
                )
                MenuItemSection(
                    menuItems: menuItemsModel.dessertMenuItems,
                    title: "Dessert"
                )
            }
        }
        .navigationTitle("Menu")
        .navigationBarItems(
            trailing: Button(action: {
                showingOptions = true
            }) {
                Image(systemName: "slider.horizontal.3")
            }
        )
    }
}

#Preview {
    MenuItemsView()
}
