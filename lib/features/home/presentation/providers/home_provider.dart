import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/home_remote_datasource.dart';
import '../../data/repositories/home_repository_impl.dart';
import '../../domain/repositories/home_repository.dart';
import '../../domain/usecases/get_dashboard_data_usecase.dart';
import 'home_state.dart';

import '../../../../core/network/network_info.dart';
import '../../../../core/storage/local_cache_service.dart';
import 'package:easy_localization/easy_localization.dart';

final homeRemoteDataSourceProvider = Provider<HomeRemoteDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return HomeRemoteDataSource(dio);
});

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  final remoteDataSource = ref.watch(homeRemoteDataSourceProvider);
  final networkInfo = ref.watch(networkInfoProvider);
  final cacheService = ref.watch(localCacheServiceProvider);
  return HomeRepositoryImpl(
    remoteDataSource: remoteDataSource,
    networkInfo: networkInfo,
    cacheService: cacheService,
  );
});

final getDashboardDataUseCaseProvider = Provider<GetDashboardDataUseCase>((ref) {
  final homeRepository = ref.watch(homeRepositoryProvider);
  return GetDashboardDataUseCase(homeRepository);
});

final homeProvider = NotifierProvider<HomeNotifier, HomeState>(() {
  return HomeNotifier();
});

class HomeNotifier extends Notifier<HomeState> {
  @override
  HomeState build() {
    // Automatically load data on initialization
    Future.microtask(() => loadData());
    return const HomeInitial();
  }

  Future<void> loadData({bool forceRefresh = false}) async {
    if (state is! HomeLoaded || forceRefresh) {
      state = const HomeLoading();
    }
    try {
      final useCase = ref.read(getDashboardDataUseCaseProvider);
      final dashboardData = await useCase.execute(forceRefresh: forceRefresh);
      state = HomeLoaded(dashboardData);
    } catch (e) {
      if (state is! HomeLoaded) {
        state = HomeError(e.toString());
      }
    }
  }

  Future<void> refresh() async {
    await loadData(forceRefresh: true);
  }
}

class RandomQuoteState {
  final String? quote;
  final DateTime? date;
  
  RandomQuoteState({this.quote, this.date});

  bool get isToday {
    if (date == null) return false;
    final now = DateTime.now();
    return date!.year == now.year && date!.month == now.month && date!.day == now.day;
  }
}

class RandomQuoteNotifier extends Notifier<RandomQuoteState> {
  static const quotes = [
    "home_quote_1",
    "home_quote_2",
    "home_quote_3",
    "home_quote_4",
    "home_quote_5",
    "home_quote_6",
    "home_quote_7",
    "home_quote_8"
  ];

  @override
  RandomQuoteState build() {
    Future.microtask(() => _load());
    return RandomQuoteState();
  }

  Future<void> _load() async {
    final cache = ref.read(localCacheServiceProvider);
    final data = cache.getCache('random_quote_daily');
    if (data != null && data is Map<String, dynamic>) {
      final dateStr = data['date'] as String?;
      final quote = data['quote'] as String?;
      if (dateStr != null && quote != null && quote.startsWith('home_quote_')) {
        final date = DateTime.tryParse(dateStr);
        if (date != null) {
          final loadedState = RandomQuoteState(quote: quote, date: date);
          if (loadedState.isToday) {
            state = loadedState;
          }
        }
      }
    }
  }

  Future<void> generateDailyQuote() async {
    if (state.isToday) return; 
    final randomQuote = (quotes.toList()..shuffle()).first;
    final now = DateTime.now();
    
    state = RandomQuoteState(quote: randomQuote, date: now);
    
    final cache = ref.read(localCacheServiceProvider);
    await cache.saveCache('random_quote_daily', {
      'quote': randomQuote,
      'date': now.toIso8601String(),
    });
  }
}

final randomQuoteProvider = NotifierProvider<RandomQuoteNotifier, RandomQuoteState>(() {
  return RandomQuoteNotifier();
});
