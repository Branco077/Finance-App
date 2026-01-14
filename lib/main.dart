import 'package:flutter/material.dart';
import 'app_router.dart';
import 'theme.dart';

void main() {
  runApp(const FinApp());
}

class FinApp extends StatelessWidget {
  const FinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'FinApp',
      theme: appTheme,
      routerConfig: router,
    );
  }
}
