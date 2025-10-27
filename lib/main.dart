//package import
import 'package:budgeta/controllers/themecontroller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

//local imports
import './routes.dart';

void main() =>runApp(ProviderScope(child: const MyApp()));
final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
final
class MyApp extends ConsumerWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final apptheme = ref.watch(themeController);
    return MaterialApp.router(
      title: 'Budgeta',
      scaffoldMessengerKey: scaffoldMessengerKey,
      debugShowCheckedModeBanner: false,
      routeInformationParser: router.routeInformationParser,
      routerDelegate: router.routerDelegate,
      routeInformationProvider: router.routeInformationProvider,
      theme: apptheme,
    );
  }
}
