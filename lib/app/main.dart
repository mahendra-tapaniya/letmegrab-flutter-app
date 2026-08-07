import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/services/service_locator.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  setupServiceLocator();
  runApp(const LetmegrabApp());
}
