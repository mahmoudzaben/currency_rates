import 'package:currency_rates/pages/main_page.dart';
import 'package:currency_rates/provider/currency_rates_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
      create: (context) => CurrencyRatesProvider(),
      child: MaterialApp(
        title: 'Currency convertor',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const MainPage(),
      ));
}
