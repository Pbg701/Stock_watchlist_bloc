import 'package:flutter_bloc/flutter_bloc.dart';
import 'watchlist_event.dart';
import 'watchlist_state.dart';
import '../../repositories/watchlist_repository.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  final WatchlistRepository repository;
  
  WatchlistBloc({required this.repository}) : super(WatchlistInitial()) {
    on<LoadWatchlist>(_onLoadWatchlist);
    on<ReorderStocks>(_onReorderStocks);
  }
  
  Future<void> _onLoadWatchlist(
    LoadWatchlist event,
    Emitter<WatchlistState> emit,
  ) async {
    emit(WatchlistLoading());
    try {
      final stocks = await repository.getWatchlist();
      emit(WatchlistLoaded(stocks));
    } catch (e) {
      emit(WatchlistError(e.toString()));
    }
  }
  
  Future<void> _onReorderStocks(
    ReorderStocks event,
    Emitter<WatchlistState> emit,
  ) async {
    final currentState = state;
    if (currentState is WatchlistLoaded) {
      try {
        await repository.reorderStocks(event.oldIndex, event.newIndex);
        final updatedStocks = await repository.getWatchlist();
        emit(WatchlistLoaded(updatedStocks));
      } catch (e) {
        emit(WatchlistError(e.toString()));
      }
    }
  }
}