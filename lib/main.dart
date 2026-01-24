
import 'package:flutter/material.dart';
import 'package:fluttertask/config/service_locator/service_locator.dart';
import 'package:fluttertask/flutter_task_app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  initServiceLocator();
  runApp(FlutterTaskApp());
}
