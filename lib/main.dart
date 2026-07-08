import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:healthself_mobile/app/app.dart';
import 'core/storage/local_cache_service.dart';
import 'dart:async';
import 'dart:developer';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:easy_localization/easy_localization.dart';

void main() {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();
    await EasyLocalization.ensureInitialized();
    
    final prefs = await SharedPreferences.getInstance();
    
    runApp(
      EasyLocalization(
        supportedLocales: const [
          Locale('id'), Locale('en'), Locale('ar'), Locale('ja'), 
          Locale('ko'), Locale('es'), Locale('fr'), Locale('zh'), 
          Locale('th'), Locale('ru')
        ],
        path: 'assets/translations',
        fallbackLocale: const Locale('id'),
        child: ProviderScope(
          overrides: [
            localCacheServiceProvider.overrideWithValue(LocalCacheService(prefs)),
          ],
          child: const App(),
        ),
      ),
    );
  }, (error, stackTrace) => log(error.toString(), stackTrace: stackTrace));
}
