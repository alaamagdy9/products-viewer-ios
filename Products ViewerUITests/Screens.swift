//
//  Screens.swift
//  Products ViewerUITests
//
//  Created by Alaa Magdy on 26/12/2026.
//

import XCTest

// Screen objects: each one knows how to find things on one screen,
// so the tests read like test cases and selectors live in one place.

struct ProductListScreen {
    let app: XCUIApplication

    var table: XCUIElement { app.tables["productsTable"] }
    var menuButton: XCUIElement { app.navigationBars.buttons["Menu"] }

    func cell(at index: Int) -> XCUIElement {
        table.cells.element(boundBy: index)
    }

    func name(at index: Int) -> String {
        cell(at: index).staticTexts["productName"].label
    }

    func price(at index: Int) -> String {
        cell(at: index).staticTexts["productPrice"].label
    }

    // Waits until the skeleton placeholders are replaced by real products.
    @discardableResult
    func waitForProducts(firstProductName: String, timeout: TimeInterval = 10) -> Bool {
        table.staticTexts[firstProductName].waitForExistence(timeout: timeout)
    }

    func openProduct(at index: Int) -> ProductDetailScreen {
        cell(at: index).tap()
        return ProductDetailScreen(app: app)
    }
}

struct ProductDetailScreen {
    let app: XCUIApplication

    var title: XCUIElement { app.staticTexts["productDetailTitle"] }
    var backButton: XCUIElement { app.navigationBars.buttons.element(boundBy: 0) }
}
