import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/watchlist_bloc/watchlist_bloc.dart';
import '../blocs/watchlist_bloc/watchlist_event.dart';
import '../blocs/watchlist_bloc/watchlist_state.dart';
import '../widgets/stock_card.dart';
import '../repositories/watchlist_repository.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          WatchlistBloc(repository: WatchlistRepository())
            ..add(LoadWatchlist()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('021 Trade - Watchlist'),
          centerTitle: true,
          backgroundColor: Colors.blue.shade800,
          foregroundColor: Colors.white,
          elevation: 0,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () {
                  context.read<WatchlistBloc>().add(LoadWatchlist());
                },
              ),
            ),
          ],
        ),
        body: const _WatchlistBody(),
      ),
    );
  }
}

class _WatchlistBody extends StatelessWidget {
  const _WatchlistBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WatchlistBloc, WatchlistState>(
      builder: (context, state) {
        if (state is WatchlistLoading) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('Loading watchlist...'),
              ],
            ),
          );
        }

        if (state is WatchlistError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64, color: Colors.red.shade300),
                const SizedBox(height: 16),
                Text('Error: ${state.message}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    context.read<WatchlistBloc>().add(LoadWatchlist());
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (state is WatchlistLoaded) {
          if (state.stocks.isEmpty) {
            return const Center(child: Text('No stocks in watchlist'));
          }

          return ReorderableListView.builder(
            buildDefaultDragHandles: false,
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: state.stocks.length,
            onReorder: (oldIndex, newIndex) {
              // Adjust index for ReorderableListView behavior
              if (newIndex > oldIndex) {
                newIndex -= 1;
              }
              context.read<WatchlistBloc>().add(
                ReorderStocks(oldIndex: oldIndex, newIndex: newIndex),
              );
            },
            itemBuilder: (context, index) {
              final stock = state.stocks[index];

              return ReorderableDragStartListener(
                key: ValueKey(stock.symbol + index.toString()),
                index: index,
                child: StockCard(stock: stock, index: index),
              );
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
