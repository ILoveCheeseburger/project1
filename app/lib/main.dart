import 'package:flutter/material.dart';

import 'router.dart';

void main() {
  runApp(const SkyApp());
}

class SkyApp extends StatelessWidget {
  const SkyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(title: 'Sky', routerConfig: router);
  }
}
