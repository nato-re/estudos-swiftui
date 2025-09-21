import UIKit

var greeting = "Hello, playground"

enum Ingredient: String {
    case chicken = "Galinhada"
    case lettuce = "Romaine Lettuce"
}
let ingredient: Ingredient = .chicken

switch ingredient {
    case .chicken:
    print("We use \(ingredient.rawValue) that has the richest flavor from all the lettuces.")

case .lettuce:
    print("We use \(ingredient.rawValue) that has the richest flavor from all the lettuces.")

}
enum RecipeInformation {
    case allergens(information: String)
    case cookingTime(minutes: Int)
    case spices(description: String)
}

// Step 8: Create constant with allergens case
let recipeInformation = RecipeInformation.allergens(information: "peanuts, milk, gluten")

// Step 9-10: Switch statement to print allergens
switch recipeInformation {
case .allergens(let information):
    print("The meal includes the following allergens: \(information).")
case .cookingTime(let minutes):
    print("This meal requires \(minutes) minutes to prepare.")
case .spices(let description):
    print("Spice profile: \(description)")
}

// Step 1: Declare sets for each booking method
let reservationsInPerson: Set<String> = ["000-345-3441", "000-345-3442", "000-345-3443"]
let reservationsOverPhone: Set<String> = ["000-345-3444", "000-345-3445", "000-345-3441"] // Note duplicate number
let reservationsOverInternet: Set<String> = ["000-345-3446", "000-345-3447", "000-345-3442"] // Note duplicate number

// Step 2: Combine all the sets into a single set
let inPersonAndOverPhone = reservationsInPerson.union(reservationsOverPhone)
print("Combined in-person and phone reservations: \(inPersonAndOverPhone)")

let allPhoneNumbers = inPersonAndOverPhone.union(reservationsOverInternet)
print("All phone numbers: \(allPhoneNumbers)")

// Step 3: Create a Set for the reservation codes
var confirmationCodes: Set<String> = ["LL3450", "LL3451", "LL3452", "LL3453"]

// Step 4: Compare the number of codes to phone numbers
print("\nPhone numbers count: \(allPhoneNumbers.count)")
print("Confirmation codes count: \(confirmationCodes.count)")

// Step 5: Insert more confirmation codes if needed
if confirmationCodes.count < allPhoneNumbers.count {
    let additionalCodesNeeded = allPhoneNumbers.count - confirmationCodes.count
    print("\nAdding \(additionalCodesNeeded) more confirmation codes")
    
    for i in 1...additionalCodesNeeded {
        let newCode = "LL\(3453 + i)"
        confirmationCodes.insert(newCode)
        print("Added new code: \(newCode)")
    }
}

print("\nUpdated confirmation codes: \(confirmationCodes)")

// Step 6: Remove canceled reservations
let canceledPhoneNumber = "000-345-3441"
let canceledConfirmationCode = "LL3450"

if allPhoneNumbers.contains(canceledPhoneNumber) {
    print("\nRemoving canceled reservation for phone: \(canceledPhoneNumber)")
    // Note: Since allPhoneNumbers is let (constant), we can't modify it
    // In real implementation, this would need to be var
}

if confirmationCodes.contains(canceledConfirmationCode) {
    print("Removing canceled confirmation code: \(canceledConfirmationCode)")
    confirmationCodes.remove(canceledConfirmationCode)
}

print("\nFinal counts:")
print("Phone numbers count: \(allPhoneNumbers.count)")
print("Confirmation codes count: \(confirmationCodes.count)")

let berries = [
    "strawberry",
    "blueberry",
    "grape",
    "goji"
]
let result = berries
    .map { "healthy \($0)\n" }
    .filter { $0.count > 5 }
    .reduce("Berries:\n") { $0 + $1 }
print(result)
