# Table of contents — Network Node Monitor

A UIKit-based iOS application built for the Linc technical assessment. The app allows users to view a list of active network nodes and drill down into their specific details.

---

## How to Run

1. Clone the repository
2. Open `NetworkNodeMonitor.xcodeproj` in Xcode
3. In the project navigator, open `Info.plist` and confirm the `BASE_URL` key is set to:
   ```
   https://network.free.beeceptor.com/nodes
   ```
4. Select a simulator or connected device running **iOS 16+**
5. Press `Cmd + R` to build and run

> No third-party dependencies or package manager setup required.

---

## Architecture

The app follows the **MVVM (Model-View-ViewModel)**

---

## Core Features

- **Node List View:** A UITableView or UICollectionView displaying a list of nodes. Each cell should show the Node Name and its current Status (e.g., Online/Offline).
- **Detail View:** Tapping a cell should push a detail view controller showing the node's IP Address, Uptime, and a visual indicator (color-coded) of its status.
- **Search/Filter:** A simple search bar to filter nodes by name.
- **Light/Dark Mode:** The app toggles between light/dark.

---

## Trade-offs & What I Would Improve

- **Persistence** — The app currently fetches fresh data on every launch. Adding a local cache with `UserDefaults` or `CoreData` would allow the last known node list to display while a new fetch is in progress.
- **Pagination** — The current implementation loads all nodes in a single request. For a production environment with hundreds of nodes, paginated fetching would be necessary.
- **Unit Tests** — The `NetworkServiceProtocol` was structured specifically to make the ViewModel testable with a mock service. Given more time, I would add XCTest coverage for `filterNodes` and the error state logic.
- **Pull to Refresh** — A `UIRefreshControl` on the table view would be a natural addition for manually re-triggering the fetch.

---

## AI Disclosure

Claude (Anthropic) was used during this project to assist with:
- `NSLayoutConstraint` for `NodeDetailViewController`.
- Generation of mock JSON Data used for Mock API tests.
- Clearing errors encounterd while developing.


[🔝](#table-of-contents--network-node-monitor)
