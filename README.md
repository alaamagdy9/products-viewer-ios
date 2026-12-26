# Products Viewer (iOS)

A UIKit app that downloads a list of products from a JSON feed and shows them in a table, with a detail screen for each product and a side menu.

I built it step by step, one feature per branch, and `main` holds the final version. The sample product data is [`products.json`](Products%20Viewer/products.json) in this repository.

## Screenshots

| Products | Loading | Side menu |
|---|---|---|
| <img src="screenshots/list.png" width="250"> | <img src="screenshots/skeleton.png" width="250"> | <img src="screenshots/menu.png" width="250"> |

| Detail (portrait) | Detail (landscape) |
|---|---|
| <img src="screenshots/detail-portrait.png" width="250"> | <img src="screenshots/detail-landscape.png" width="520"> |

## Features

- Downloads the product feed with `URLSession` and async/await, and decodes it with `Decodable`.
- Custom table cell built with Auto Layout: image on the left, title, a description of up to 2 lines, and the price on the right.
- Cleans up the feed data before showing it: removes HTML line breaks and extra spaces from descriptions, and adds the `$` to prices.
- A skeleton placeholder and an activity indicator while the products load.
- Product images are downloaded in the background and cached. Reused cells cancel the old download, so a row never shows another product's image.
- A detail screen that changes its layout between portrait and landscape.
- A side menu on the left, opened with a button or by swiping from the edge.

## Built with

| | |
|---|---|
| UI | UIKit, storyboard and code-based Auto Layout |
| Networking | `URLSession` with async/await |
| Libraries (Swift Package Manager) | [AlamofireImage](https://github.com/Alamofire/AlamofireImage) for downloading and caching images, [SkeletonView](https://github.com/Juanpe/SkeletonView) for the loading placeholder, [NVActivityIndicatorView](https://github.com/ninjaprox/NVActivityIndicatorView) for the spinner, [ENSwiftSideMenu](https://github.com/evnaz/ENSwiftSideMenu) for the side menu |
| UI tests | XCTest / XCUITest |

## UI tests

Six XCUITest cases in [`Products ViewerUITests`](Products%20ViewerUITests), written with screen objects (the Page Object Model for iOS): [`Screens.swift`](Products%20ViewerUITests/Screens.swift) knows how to find things on each screen, so the tests read like test cases.

| ID | Test | Checks |
|---|---|---|
| TC-iOS-01 | `testListShowsEveryProductInTheFeed` | All 6 products load, in order |
| TC-iOS-02 | `testPriceIsShownWithDollarSign` | The price is formatted as `$199.99` |
| TC-iOS-03 | `testTappingAProductOpensItsDetailScreen` | Tapping a row opens the right product |
| TC-iOS-04 | `testBackFromDetailReturnsToTheList` | Back returns to the full list |
| TC-iOS-05 | `testDetailScreenKeepsTheProductAfterRotation` | The detail screen survives a rotation to landscape |
| TC-iOS-06 | `testMenuButtonOpensTheSideMenu` | The menu button opens the side menu |

The tests launch the app with `-useLocalFeed`, so it reads the bundled `products.json` instead of the network. That keeps every run identical and independent of connectivity. Views the tests need carry an `accessibilityIdentifier`, and the menu button has an accessibility label that VoiceOver reads too.

Run them in Xcode with **Product > Test** (Cmd+U), or:
```bash
xcodebuild test -project "Products Viewer.xcodeproj" -scheme "Products ViewerUITests" -destination "platform=iOS Simulator,name=iPhone 18 Pro"
```

## Branches

| Branch | What it adds |
|---|---|
| `Assignment-#1---Products-Viewer` | The product list, loading states, the detail screen and image caching |
| `Assignment-#2---Create-custom-UITableView-cell` | The custom cell with image, title, description and price |
| `Assignment-#3---Integrate-the-app-into-a-side-menu` | The side menu |
| `main` | The final app, same as Assignment 3 |

## Running it

1. Open `Products Viewer.xcodeproj` in Xcode 27 or later.
2. Wait for Xcode to download the Swift packages.
3. Pick an iPhone simulator and press Run.

The sample products and their images come from [DummyJSON](https://dummyjson.com), a free API of test data.
