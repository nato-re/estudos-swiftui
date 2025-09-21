//
//  Identifiable.swift
//  Reservas
//
//  Created by nato on 24/07/25.
//

import SwiftUI

struct Item: Identifiable {
    var id = UUID()
    var name: String
}

class Model: ObservableObject {
    @Published var items: [Item] = menuItems()
    
    static func menuItems () -> [Item]{
        return [
            Item(name: "Lasagna"),
            Item(name: "Fettuccini Alfredo"),
            Item(name: "Spaghetti"),
            Item(name: "Avocado Toast"),
            Item(name: "Tortellini"),
            Item(name: "Pizza")
        ]
    }
}

struct ListView: View {
    @ObservedObject private var model = Model()

    var body: some View {
        VStack {
            List(model.items) { item in
                Text(item.name)
            }
        }
    }
}

#Preview {
    ListView()
}
