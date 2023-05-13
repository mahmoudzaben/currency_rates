import 'package:currency_rates/model/currency.dart';
import 'package:currency_rates/provider/currency_provider.dart';
import 'package:currency_rates/widget/currency_listtile.dart';
import 'package:currency_rates/widget/currencey_search.dart';
import 'package:flutter/material.dart';

class CurrencyPage extends StatefulWidget {
  final String title;
  final List<Currency> currencies;

  const CurrencyPage({
    super.key,
    this.title = 'Select currency',
    this.currencies = const [],
  });

  @override
  State<CurrencyPage> createState() => _CurrencyPageState();
}

class _CurrencyPageState extends State<CurrencyPage> {
  String searchText = '';
  late Future<List<Currency>> currenciesFuture;
  List<Currency> selectedCurrencies = [];

  @override
  void initState() {
    super.initState();
    selectedCurrencies = widget.currencies;
    currenciesFuture = CurrencyProvider().getCurrencies();
  }

  bool containsSearchText(Currency currency) {
    final textLower = searchText.toLowerCase();
    final codeLower = currency.code.toLowerCase();
    final descriptionLower = currency.description.toLowerCase();

    return codeLower.contains(textLower) ||
        descriptionLower.contains(textLower);
  }

  @override
  Widget build(BuildContext context) => WillPopScope(
      onWillPop: () async {
        submit();
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(widget.title),
          actions: [
            Padding(
              padding: const EdgeInsets.fromLTRB(0.0, 0.0, 10, 0.0),
              child: TextButton(
                  onPressed: () => submit(),
                  child: const Text(
                    'Done',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  )),
            )
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(60),
            child: CurrenceySearch(
              text: searchText,
              onTextChanged: (text) => setState(() => searchText = text),
            ),
          ),
        ),
        body: Center(
          child: FutureBuilder<List<Currency>>(
            future: currenciesFuture,
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              } else {
                List<Currency> currencies =
                    snapshot.data!.where(containsSearchText).toList();
                return buildCurrencies(currencies);
              }
            },
          ),
        ),
      ));

  Widget buildCurrencies(List<Currency> currencies) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
              //itemExtent: 66.0,
              itemCount: currencies.length,
              itemBuilder: (context, index) {
                final currency = currencies[index];
                final isSelected = selectedCurrencies.contains(currency);

                return CurrencyListTile(
                  currency: currency,
                  isSelected: isSelected,
                  onSelectedCurrency: selectCurrency,
                );
              }),
        ),
      ],
    );
  }

  void selectCurrency(Currency currency) {
    final isSelected = selectedCurrencies.contains(currency);
    debugPrint('Currency ${currency.code} is selected');
    setState(() => isSelected
        ? selectedCurrencies.remove(currency)
        : selectedCurrencies.add(currency));
  }

  void submit() => Navigator.pop(context, selectedCurrencies);
}
