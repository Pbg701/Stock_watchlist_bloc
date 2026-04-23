import 'package:stock_watchlist_bloc/models/stock_model.dart';

class WatchlistRepository {
  // Sample data
  static List<Stock> _stocks = const [
    Stock(symbol: 'AAPL', name: 'Apple Inc.', currentPrice: 175.34, change: 2.3),
    Stock(symbol: 'GOOGL', name: 'Google', currentPrice: 142.56, change: -1.2),
    Stock(symbol: 'MSFT', name: 'Microsoft', currentPrice: 378.85, change: 1.5),
    Stock(symbol: 'AMZN', name: 'Amazon', currentPrice: 145.90, change: -0.8),
    Stock(symbol: 'TSLA', name: 'Tesla', currentPrice: 245.67, change: 3.2),
  ];
  
  Future<List<Stock>> getWatchlist() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_stocks);
  }
  
  Future<void> reorderStocks(int oldIndex, int newIndex) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final List<Stock> updatedList = List.from(_stocks);
    final Stock item = updatedList.removeAt(oldIndex);
    updatedList.insert(newIndex, item);
    _stocks = updatedList;
  }
}