//
//  Estudos_iOSTests.swift
//  Estudos-iOSTests
//
//  Created by nato on 24/07/25.
//

@testable import Estudos_iOS
import XCTest

final class ImplementUnitTestingTests: XCTestCase {

   func example() async throws {
        // Write your test here and use APIs like `#expect(...)` to check expected conditions.
    }
    
    func test_calculateTotal_salesTaxTwentyPercent() {
      let items = [
        CheckoutItem(name: "Fish and Chips", price: 625),
        CheckoutItem(name: "Cheeseburger", price: 850),
        CheckoutItem(name: "Milkshake", price: 325),
        CheckoutItem(name: "Black Coffee", price: 175),
      ]
      let taxPercentage = 20

      let totalToPay = calculateTotal(items: items, localTaxPercent: taxPercentage)

      XCTAssertEqual(totalToPay, 2370)
    }

}
