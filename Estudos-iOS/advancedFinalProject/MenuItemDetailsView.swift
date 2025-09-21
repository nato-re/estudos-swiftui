//
//  MenuItemDetailsView.swift
//  Estudos-iOS
//
//  Created by nato on 25/07/25.
//

import SwiftUI

struct MenuItemDetailsView: View {
    let menuItem: MenuItem
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Image("littleLemonLogo")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(maxWidth: .infinity)
                    .cornerRadius(10)
                
                Text(menuItem.title)
                    .font(.largeTitle)
                
                Text("$\(menuItem.price, specifier: "%.2f")")
                    .font(.title2)
                    .foregroundColor(.secondary)
                
                Divider()
                
                Text("Ingredients")
                    .font(.headline)
                
                ForEach(menuItem.ingredients, id: \.self) { ingredient in
                    Text("• \(ingredient.rawValue)")
                }
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    MenuItemDetailsView(menuItem:MenuViewModel().foodMenuItems[0])
}
