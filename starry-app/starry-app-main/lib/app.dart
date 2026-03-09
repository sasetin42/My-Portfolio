
import 'package:flutter/material.dart';
import 'package:starry_app/app/routing/router.dart';
import 'package:starry_app/core/components/dialogs/dialog_service.dart';
import 'package:starry_app/core/themes/theme.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key, required this.rootNavigatorKey});

  final GlobalKey<NavigatorState> rootNavigatorKey;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    DialogService().init(widget.rootNavigatorKey);
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Starry App',
          theme: AppTheme.lightTheme,

          routerConfig: router(widget.rootNavigatorKey),
        );
      },
    );
  }
}
