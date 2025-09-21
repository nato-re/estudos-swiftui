import XCTest
@testable import Estudos_iOS

class MenuItemTests: XCTestCase {
    
    // Test 1: Verify title initialization
    func test_menuItemTitle_shouldMatchInitializedValue() {
        // Arrange
        let expectedTitle = "Limonada"
        let testItem = MenuItem(
            title: expectedTitle,
            price: 12.99,
            menuCategory: .food,
            ingredients: [.lime, .sugarCane]
        )
        
        // Act
        let actualTitle = testItem.title
        
        // Assert
        XCTAssertEqual(actualTitle, expectedTitle,
                      "Menu item title should match the initialized value")
    }
    
    // Test 2: Verify ingredients initialization
    func test_menuItemIngredients_shouldMatchInitializedValue() {
        // Arrange
        let expectedIngredients: [Ingredient] = [.blackBeans, .farofa]
        let testItem = MenuItem(
            title: "Feijãozin daquele naipe",
            price: 14.99,
            menuCategory: .food,
            ingredients: expectedIngredients
        )
        
        // Act
        let actualIngredients = testItem.ingredients
        
        // Assert
        XCTAssertEqual(actualIngredients, expectedIngredients,
                      "Menu item ingredients should match the initialized value")
    }
}

