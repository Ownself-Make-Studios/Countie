//
//  ContentView.swift
//  Countie
//
//  Created by Nabil Ridhwan on 22/10/24.
//

import SwiftData
import SwiftUI
import WidgetKit

extension View {
    @ContentBuilder
    func adaptiveGlassButtonStyle() -> some View {
        if #available(iOS 26.0, *) {
            self.buttonStyle(.glass)
        } else {
            self.buttonStyle(.bordered)
        }
    }
}

struct ContentView: View {
    @Namespace private var animationNamespace
    @EnvironmentObject var countdownStore: CountdownStore
    @EnvironmentObject var sheetStore: SheetStore

    @Environment(\.modelContext) private var modelContext

    @State private var showAddModal = false
    @State private var showPastCountdowns = false
    @State private var showCalendarModal = false
    @State private var searchText: String = ""

    @State private var displayedCountdowns: [CountdownItem] = []

    private func onCloseModal() {
        countdownStore.fetchCountdowns()
    }

    var body: some View {
        NavigationStack {
            VStack {
                if displayedCountdowns.isEmpty {
                    ContentUnavailableView(
                        "No Countdowns Yet :(",
                        systemImage: "calendar",
                        description: Text(
                            "Add a countdown by tapping the plus button!"
                        )
                    )
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    CountdownListView(
                        countdowns: displayedCountdowns,
                        onClose: onCloseModal,
                    )
                    .refreshable {
                        countdownStore.fetchCountdowns()
                    }

                }

                if showPastCountdowns {
                    Text("Showing past countdowns")
                        .font(.caption)
                        .italic()
                        .opacity(0.7)
                        .frame(maxWidth: .infinity)
                }
            }

            .toolbar {
                ToolbarItem(placement: .bottomBar) {
                    Button {
                        showPastCountdowns = !showPastCountdowns
                    } label: {
                        Label(
                            "Past Countdowns",
                            systemImage:
                                "clock.arrow.trianglehead.counterclockwise.rotate.90"
                        )

                    }
                    .tint(
                        showPastCountdowns ? Color.accentColor : Color.primary
                    )
                }

                if #available(iOS 26.0, *) {
                    ToolbarSpacer(.flexible, placement: .bottomBar)
                    DefaultToolbarItem(kind: .search, placement: .bottomBar)

                    ToolbarSpacer(.flexible, placement: .bottomBar)

                }

                ToolbarItem(placement: .bottomBar) {
                    Button {
                        showAddModal = true
                    } label: {
                        Label("Add Countdown", systemImage: "plus")
                    }
                    .matchedTransitionSource(
                        id: "addButton",
                        in: animationNamespace
                    )
                }

                ToolbarItem {
                    NavigationLink(destination: SettingsView()) {
                        Label("Settings", systemImage: "gearshape")
                            .labelStyle(.titleAndIcon)
                    }
                }

            }
        }
        .fullScreenCover(isPresented: $showAddModal) {
            AddCountdownView()
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") {
                            showAddModal = false
                        }
                    }

                }
                .navigationTransition(
                    .zoom(sourceID: "addButton", in: animationNamespace)
                )
        }
        .sheet(isPresented: $showCalendarModal) {
            NavigationStack {
                CalendarEventsView(
                    onSelectEvent: { _ in
                        showAddModal = false
                        showCalendarModal = false
                        countdownStore.fetchCountdowns()
                    }
                )
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") {
                            showCalendarModal = false
                        }
                    }

                }
            }
        }
        .sheet(item: $sheetStore.isSelectedCountdown) { countdown in
            NavigationView {
                CountdownDetailView(
                    countdown: countdown,
                ) {
                    countdownStore.fetchCountdowns()
                }
                .presentationSizing(CustomPresentationSizing())

            }
        }
        .onChange(of: showAddModal) { oldValue, newValue in
            if oldValue != newValue && newValue == false {
                // AddCountdownView was dismissed
                countdownStore.fetchCountdowns()
            }
        }
        .onChange(of: showPastCountdowns) { oldValue, newValue in
            if newValue {
                displayedCountdowns = countdownStore.passedCountdowns
            } else {
                displayedCountdowns = countdownStore.upcomingCountdowns
            }
        }
        // Update when countdownStore changes
        .onChange(of: countdownStore.countdowns) { _, _ in
            if showPastCountdowns {
                displayedCountdowns = countdownStore.passedCountdowns
            } else {
                displayedCountdowns = countdownStore.upcomingCountdowns
            }
        }
        .modifier(
            AppIntentExecutionModifier(
                countdownStore: countdownStore,
                sheetStore: sheetStore
            )
        )
        .onAppear {
            displayedCountdowns = countdownStore.upcomingCountdowns
        }
    }

}

struct AppIntentExecutionModifier: ViewModifier {
    let countdownStore: CountdownStore
    let sheetStore: SheetStore

    init(countdownStore: CountdownStore, sheetStore: SheetStore) {
        self.countdownStore = countdownStore
        self.sheetStore = sheetStore
    }

    func body(content: Content) -> some View {
        if #available(iOS 26.0, *) {
            content
                .onAppIntentExecution(OpenCountdownIntent.self) { intent in
                    if let countdown = countdownStore.upcomingCountdowns.first(
                        where: { $0.id.uuidString == intent.target.id })
                    {
                        sheetStore.isSelectedCountdown = countdown
                    }

                }
        } else {
            content
        }
    }
}

// https://stackoverflow.com/a/79020867
struct CustomPresentationSizing: PresentationSizing {
    func proposedSize(
        for root: PresentationSizingRoot,
        context: PresentationSizingContext
    ) -> ProposedViewSize {
        .init(width: 500, height: 800)
    }
}

#Preview {
    let container = CountieModelContainer.sharedModelContainer
    let store = CountdownStore(context: container.mainContext)
    ContentView()
        .modelContainer(container)
        .environmentObject(store)
        .environmentObject(SheetStore())
}
