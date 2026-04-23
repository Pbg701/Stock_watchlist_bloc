# 📈 Stock Watchlist (Flutter BLoC)

## 🚀 Features

* Display stock watchlist
* Drag & drop reorder functionality
* BLoC state management
* Clean UI

## 🏗 Architecture

* Feature-based folder structure
* Separation of concerns (UI vs Business Logic)
* BLoC pattern used

## 🔄 State Management

* Events:

  * LoadWatchlist
  * ReorderStocks
* States:

  * Loading
  * Loaded
  * Error

## 🎯 Key Implementation

* Used `ReorderableListView`
* Custom drag using `ReorderableDragStartListener`
* Immutable state updates

## ▶️ How to Run

1. flutter pub get
2. flutter run

## 📌 Notes

* Sample static data used
* Focus on UI/UX + architecture
