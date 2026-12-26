//
//  ProductsViewerUITests.swift
//  Products ViewerUITests
//
//  Created by Alaa Magdy on 26/12/2026.
//

import XCTest

final class ProductsViewerUITests: XCTestCase {

    private var app: XCUIApplication!
    private var list: ProductListScreen!

    // The bundled products.json holds 6 products, and the first is the iPhone 5s.
    private let expectedProductCount = 6
    private let firstProductName = "iPhone 5s"

    @MainActor
    override func setUpWithError() throws {
        continueAfterFailure = false
        XCUIDevice.shared.orientation = .portrait

        app = XCUIApplication()
        // Read the bundled feed so the tests never depend on the network.
        app.launchArguments = ["-useLocalFeed"]
        app.launch()

        list = ProductListScreen(app: app)
        XCTAssertTrue(list.waitForProducts(firstProductName: firstProductName),
                      "The product list did not load")
    }

    @MainActor
    override func tearDownWithError() throws {
        XCUIDevice.shared.orientation = .portrait
    }

    // TC-iOS-01
    @MainActor
    func testListShowsEveryProductInTheFeed() {
        XCTAssertEqual(list.table.cells.count, expectedProductCount)
        XCTAssertEqual(list.name(at: 0), firstProductName)
    }

    // TC-iOS-02
    @MainActor
    func testPriceIsShownWithDollarSign() {
        XCTAssertEqual(list.price(at: 0), "$199.99")
    }

    // TC-iOS-03
    @MainActor
    func testTappingAProductOpensItsDetailScreen() {
        let detail = list.openProduct(at: 0)

        XCTAssertTrue(detail.title.waitForExistence(timeout: 5))
        XCTAssertEqual(detail.title.label, firstProductName)
    }

    // TC-iOS-04
    @MainActor
    func testBackFromDetailReturnsToTheList() {
        let detail = list.openProduct(at: 0)
        XCTAssertTrue(detail.title.waitForExistence(timeout: 5))

        detail.backButton.tap()

        XCTAssertTrue(list.table.waitForExistence(timeout: 5))
        XCTAssertEqual(list.table.cells.count, expectedProductCount)
    }

    // TC-iOS-05
    @MainActor
    func testDetailScreenKeepsTheProductAfterRotation() {
        let detail = list.openProduct(at: 0)
        XCTAssertTrue(detail.title.waitForExistence(timeout: 5))

        XCUIDevice.shared.orientation = .landscapeLeft

        XCTAssertTrue(detail.title.waitForExistence(timeout: 5))
        XCTAssertEqual(detail.title.label, firstProductName)
    }

    // TC-iOS-06
    @MainActor
    func testMenuButtonOpensTheSideMenu() {
        list.menuButton.tap()

        XCTAssertTrue(app.staticTexts["TableView"].waitForExistence(timeout: 5))
    }
}
