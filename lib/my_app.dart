import 'package:banha_provider/counter_provider.dart';
import 'package:banha_provider/home.dart';
import 'package:banha_provider/theme_privder.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CounterProvider()),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder:
            (context, provider, child) => MaterialApp(
              theme: ThemeData(
                brightness:
                    provider.isDarkMode ? Brightness.dark : Brightness.light,
              ),
              home: MyHomePage(),
            ),
      ),
    );
  }
}
