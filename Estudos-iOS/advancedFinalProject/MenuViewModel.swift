//
//  MenuViewViewModel.swift
//  Estudos-iOS
//
//  Created by nato on 25/07/25.
//

import Foundation

class MenuViewModel: ObservableObject {
    let foodMenuItems: [MenuItem] = [
        MenuItem(
            title: "Feijoada Completa",
            price: 32.90,
            menuCategory: .food,
            ingredients: [.blackBeans, .pork, .beef, .sausage, .collardGreens, .farofa, .rice]
        ),
        MenuItem(
            title: "Moqueca de Camarão",
            price: 45.50,
            menuCategory: .food,
            ingredients: [.cassava, .coconut, .tomato, .onion, .garlic, .rice]
        ),
        MenuItem(
            title: "Churrasco Brasileiro",
            price: 38.75,
            menuCategory: .food,
            ingredients: [.beef, .sausage, .chicken, .farofa, .rice]
        ),
        MenuItem(
            title: "Pão de Queijo",
            price: 8.50,
            menuCategory: .food,
            ingredients: [.cassava, .cheese]
        ),
        MenuItem(
            title: "Acarajé",
            price: 15.90,
            menuCategory: .food,
            ingredients: [.blackBeans, .onion, .garlic]
        ),
        MenuItem(
            title: "Vatapá",
            price: 22.40,
            menuCategory: .food,
            ingredients: [.coconut, .cassava, .chicken]
        ),
        MenuItem(
            title: "Farofa de Bacon",
            price: 12.90,
            menuCategory: .food,
            ingredients: [.farofa, .pork, .onion]
        ),
        MenuItem(
            title: "Tutu à Mineira",
            price: 18.75,
            menuCategory: .food,
            ingredients: [.blackBeans, .garlic, .onion, .farofa]
        ),
        MenuItem(
            title: "Frango à Passarinho",
            price: 28.90,
            menuCategory: .food,
            ingredients: [.chicken, .garlic, .onion]
        ),
        MenuItem(
            title: "Baião de Dois",
            price: 24.50,
            menuCategory: .food,
            ingredients: [.rice, .blackBeans, .cheese, .sausage]
        ),
        MenuItem(
            title: "Coxinha",
            price: 6.90,
            menuCategory: .food,
            ingredients: [.chicken, .cassava]
        ),
        MenuItem(
            title: "Empadão Goiano",
            price: 19.90,
            menuCategory: .food,
            ingredients: [.chicken, .sausage, .cheese, .tomato]
        )
    ]

    let drinkMenuItems: [MenuItem] = [
        MenuItem(
            title: "Caipirinha",
            price: 14.90,
            menuCategory: .drink,
            ingredients: [.lime, .sugar]
        ),
        MenuItem(
            title: "Guaraná Antarctica",
            price: 7.50,
            menuCategory: .drink,
            ingredients: [.guarana]
        ),
        MenuItem(
            title: "Caldo de Cana",
            price: 9.90,
            menuCategory: .drink,
            ingredients: [.sugar]
        ),
        MenuItem(
            title: "Cafézinho",
            price: 3.50,
            menuCategory: .drink,
            ingredients: [.coffee]
        ),
        MenuItem(
            title: "Batida de Coco",
            price: 12.90,
            menuCategory: .drink,
            ingredients: [.coconut, .condensedMilk]
        ),
        MenuItem(
            title: "Açaí na Tigela",
            price: 16.50,
            menuCategory: .drink,
            ingredients: [.coconut, .condensedMilk]
        ),
        MenuItem(
            title: "Chimarrão",
            price: 5.00,
            menuCategory: .drink,
            ingredients: []
        ),
        MenuItem(
            title: "Suco de Maracujá",
            price: 8.90,
            menuCategory: .drink,
            ingredients: []
        )
    ]

    let dessertMenuItems: [MenuItem] = [
        MenuItem(
            title: "Brigadeiro",
            price: 5.90,
            menuCategory: .dessert,
            ingredients: [.chocolate, .condensedMilk]
        ),
        MenuItem(
            title: "Pudim de Leite",
            price: 9.50,
            menuCategory: .dessert,
            ingredients: [.condensedMilk, .eggs, .sugar]
        ),
        MenuItem(
            title: "Beijinho",
            price: 4.90,
            menuCategory: .dessert,
            ingredients: [.coconut, .condensedMilk]
        ),
        MenuItem(
            title: "Romeu e Julieta",
            price: 11.90,
            menuCategory: .dessert,
            ingredients: [.cheese, .guavaPaste]
        )
    ]}
