import 'package:banha_provider/counter_provider.dart';
import 'package:banha_provider/counter_text.dart';
import 'package:banha_provider/second.dart';
import 'package:banha_provider/theme_privder.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Welcome to the Home Page'),
              SizedBox(height: 20),
              Consumer<ThemeProvider>(
                builder:
                    (context, thProvider, child) => SwitchListTile(
                      value: thProvider.isDarkMode,
                      onChanged: (value) => thProvider.toggleModel(),
                    ),
              ),
              SizedBox(height: 20),
              Text('You have pushed the button this many times:'),
              Consumer<CounterProvider>(
                builder:
                    (context, provider, child) => Text(
                      '${provider.counter}',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
              ),
              //CounterText(),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MySecondPage()),
                    ),
                child: Text('Go to Next Page'),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(
            onPressed:
                () =>
                    Provider.of<CounterProvider>(
                      context,
                      listen: false,
                    ).decrement(),
            child: Icon(Icons.remove),
          ),
          SizedBox(width: 20),
          FloatingActionButton(
            onPressed:
                () =>
                    Provider.of<CounterProvider>(
                      context,
                      listen: false,
                    ).increment(),
            child: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
