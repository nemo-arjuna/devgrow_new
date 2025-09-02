import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sqflite/sqflite.dart'; // Pastikan import sqflite
import 'providers/material_provider.dart';
import 'providers/bookmark_provider.dart';
import 'services/database_service.dart';
import 'screens/home_page.dart';

void main() async {
  // Ensure Flutter is initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize database dengan error handling yang better
  try {
    final dbService = DatabaseService();
    await dbService.database; // Initialize database
    print('Database initialized successfully'); // Debug only
  } catch (error) {
    print('Error initializing database: $error');
    // Jangan crash app, teruskan saja
  }

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => MaterialProvider(),
          lazy: false,
        ),
        ChangeNotifierProvider(
          create: (context) => BookmarkProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'Devgrow',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          useMaterial3: true,
          fontFamily: 'Inter', // Pastikan font Inter ada di pubspec.yaml
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white, // Changed to white to match home
            foregroundColor: Colors.black, // Changed to black
            elevation: 0, // Remove shadow
            iconTheme: IconThemeData(color: Colors.black),
          ),
        ),
        home: HomePage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}