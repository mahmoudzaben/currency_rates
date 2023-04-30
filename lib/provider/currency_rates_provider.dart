import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class CurrencyRatesProvider with ChangeNotifier {
  CurrencyRatesProvider() {
    updateRates();
  }

  String _lastUpdate = "";
  String get lastUpdate => _lastUpdate;

  Map<String, double> _rates = {};
  Map<String, double> get rates => Map.from(_rates);

  Map<String, double> ratesFromJson(json) {
    return Map.from(json)
        .map((key, value) => MapEntry<String, double>(key, value.toDouble()));
  }

  updateRates() async {
    //await Future.delayed(const Duration(seconds: 2));
    // Load data from application storage.
    //Map<String, double> currencyRates = await loadCurrencyRates();
    // Load data from web api.
    Map<String, double> currencyRates = await fetchCurrencyRates();
    if (currencyRates.isNotEmpty) {
      _rates = currencyRates;
      final String formatedDate =
          DateFormat('dd MMM yyyy kk:mm').format(DateTime.now());
      _lastUpdate = 'Last updated: $formatedDate';
      notifyListeners();
    }
  }

  // https://api.exchangerate.host/latest?base=USD
  Future fetchCurrencyRates() async {
    //CurrencyRate? result;
    Map<String, double> result = {};
    try {
      var uri = Uri(
          scheme: 'https',
          host: 'api.exchangerate.host',
          path: 'latest',
          queryParameters: {'base': 'USD'});

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final ratesJson = jsonDecode(response.body);
        final bool success = ratesJson['success'];
        if (success) {
          final json = ratesJson['rates'];
          result = Map.from(json).map(
              (key, value) => MapEntry<String, double>(key, value.toDouble()));
        }
      }
    } catch (e) {
      debugPrint('Somthing went wrong with error: $e');
    }

    return result;
  }

  Future loadCurrencyRates() async {
    final data = await rootBundle.loadString('assets/rates.json');
    final ratesJson = jsonDecode(data);
    final json = ratesJson['rates'];

    Map<String, double> result = Map.from(json)
        .map((key, value) => MapEntry<String, double>(key, value.toDouble()));

    notifyListeners();

    return result;
    // return json.forEach((key, value) {
    //   CurrencyRate(code: key, rate: value);
    // }).toList()
    //   ..sort((c1, c2) => c1.code.compareTo(c2.code));
  }
}
