//
//  ProductService.swift
//  Products Viewer
//
//  Created by Alaa Magdy on 02/11/2026.
//

import Foundation

struct ProductService {
    // The sample feed is products.json in this repository, so the app needs no private server.
    private let feedURL = URL(string: "https://raw.githubusercontent.com/alaamagdy9/products-viewer-ios/main/Products%20Viewer/products.json")! //force unwrap it bec we know its a valid url

    // UI tests launch the app with this argument so they read the bundled copy and never depend on the network.
    static let localFeedArgument = "-useLocalFeed"

    func fetchProducts() async throws -> [Product] { //can throw errors and return list of product objects
                                                //async so the app does not freeze
        if ProcessInfo.processInfo.arguments.contains(Self.localFeedArgument) {
            guard let localURL = Bundle.main.url(forResource: "products", withExtension: "json") else {
                throw URLError(.fileDoesNotExist)
            }
            return try decodeProducts(from: Data(contentsOf: localURL))
        }

        let (data, response) = try await URLSession.shared.data(from: feedURL)    //get request  to the server and wait for the response
        //and await for the asynchronus work

        guard let httpResponse = response as? HTTPURLResponse else {
                    throw URLError(.badServerResponse)        // check Only an HTTP response has a status code.
                }

        // did it return 200
        guard httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        return try decodeProducts(from: data)
    }

    // The feed is an array of wrappers, and we only want what's inside them.
    private func decodeProducts(from data: Data) throws -> [Product] {
        let wrappers = try JSONDecoder().decode([ProductWrapper].self, from: data)  //Converts JSON data into Swift objects.
        return wrappers.map { $0.product }
    }
}
