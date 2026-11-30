//  CountieTests.swift
//  CountieTests
//
//  Created by Nabil Ridhwan on 22/10/24.
//

import SwiftData
import Testing
@testable import Countie

@MainActor
struct CountieTests {
    let container: ModelContainer

    var context: ModelContext {
        container.mainContext
    }

    // Swift Testing creates a new suite instance for each test case.
    init() throws {
        let schema = Schema([CountdownItem.self])
        let configuration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: true,
            cloudKitDatabase: .none
        )
        container = try ModelContainer(for: schema, configurations: [configuration])
    }

    @Test func example() {
        // Write your test here using context.
    }
}
