import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:luxe_auto_app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // TODO: Initialize Firebase, Hive, etc. here in Phase 2
  
  runApp(
    const ProviderScope(
      child: LuxeAutoApp(),
    ),
  );
}
