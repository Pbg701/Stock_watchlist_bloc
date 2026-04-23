import 'package:equatable/equatable.dart';

abstract class WatchlistEvent extends Equatable {
  const WatchlistEvent();
  
  @override
  List<Object?> get props => [];
}

class LoadWatchlist extends WatchlistEvent {}

class ReorderStocks extends WatchlistEvent {
  final int oldIndex;
  final int newIndex;
  
  const ReorderStocks({required this.oldIndex, required this.newIndex});
  
  @override
  List<Object?> get props => [oldIndex, newIndex];
}