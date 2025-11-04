import 'package:banha_provider/counter_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CounterText extends StatelessWidget {
  const CounterText({super.key});

  @override
  Widget build(BuildContext context) {
    CounterProvider provider = Provider.of<CounterProvider>(
      context,
      listen: true,
    );
    return Text(
      '${provider.counter}',
      style: Theme.of(context).textTheme.headlineMedium,
    );
  }
}
