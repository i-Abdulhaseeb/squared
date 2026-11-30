import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:squared/app/router/app_router.dart';
import 'package:squared/app/theme/theme.dart';

void main() {
  runApp(const ProviderScope(child: SquaredApp()));
}

class SquaredApp extends ConsumerWidget {
  const SquaredApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Squared',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      routerConfig: router,
    );
  }
}
