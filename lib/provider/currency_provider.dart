import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:currency_rates/model/currency.dart';

class CurrencyProvider {

  Future<List<Currency>> getCurrencies() async {
    String data = await rootBundle.loadString('assets/currency_data.json');
    final currenciesJson = jsonDecode(data);

    List<Currency> currenciesList = currenciesJson.map<Currency>(Currency.fromJson).toList();
    return currenciesList
      ..sort((c1, c2) => c1.code.compareTo(c2.code));
  }
}
