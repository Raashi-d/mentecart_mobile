import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load .env file before app starts
  await dotenv.load(fileName: '.env');

  runApp(const MenteCartApp());
}
