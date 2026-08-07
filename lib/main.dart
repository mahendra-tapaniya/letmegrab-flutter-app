import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/services/service_locator.dart';
import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set orientation
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // Setup Service Locator (GetIt)
  setupServiceLocator();

  runApp(const LetmegrabApp());
}
