import 'package:equatable/equatable.dart';

class Stock extends Equatable {
  final String symbol;
  final String name;
  final double currentPrice;
  final double change;
  final String logoAsset; // For demo purposes
  
  const Stock({
    required this.symbol,
    required this.name,
    required this.currentPrice,
    required this.change,
    this.logoAsset = 'assets/stock_placeholder.png',
  });
  
  @override
  List<Object?> get props => [symbol, name, currentPrice, change];
  
  Stock copyWith({
    String? symbol,
    String? name,
    double? currentPrice,
    double? change,
    String? logoAsset,
  }) {
    return Stock(
      symbol: symbol ?? this.symbol,
      name: name ?? this.name,
      currentPrice: currentPrice ?? this.currentPrice,
      change: change ?? this.change,
      logoAsset: logoAsset ?? this.logoAsset,
    );
  }
}