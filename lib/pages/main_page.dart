import 'package:currency_rates/model/currency.dart';
import 'package:currency_rates/pages/currency_page.dart';
import 'package:currency_rates/provider/currency_rates_provider.dart';
import 'package:currency_rates/widget/circular_countdown.dart';
import 'package:currency_rates/widget/midmarket_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class MainPage extends StatefulWidget {
  final String title;
  const MainPage({
    super.key,
    this.title = 'Convert',
  });

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final _rateController = TextEditingController();
  List<Currency> currencies = [];
  static const int _duration = 60;
  late CurrencyRatesProvider _provider;
  late int _selectedIndex;
  late double _amount;

  @override
  void initState() {
    super.initState();
    _selectedIndex = 0;
    _amount = 1;

    if (currencies.isEmpty) {
      currencies = Currency.defaultCurrencyItems();
    }
  }

  @override
  void dispose() {
    _rateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _provider = Provider.of<CurrencyRatesProvider>(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        titleTextStyle: const TextStyle(fontSize: 22),
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          CircularCountdown(
              duration: _duration, onComplete: () => refreshRates()),
          Flexible(
            child: ReorderableListView.builder(
              shrinkWrap: true,
              itemCount: currencies.length,
              onReorder: onReorder,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              itemBuilder: (context, index) {
                final currency = currencies[index];
                return buildCurrencyListItem(index, currency);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                    onPressed: () {
                      navigateToCurrencyPage(context);
                    },
                    style: TextButton.styleFrom(
                        backgroundColor: Colors.blue.shade50,
                        foregroundColor: Colors.blue.shade600,
                        textStyle:
                            const TextStyle(fontWeight: FontWeight.normal)),
                    icon: const Icon(
                      Icons.add,
                    ),
                    label: const Text('Add currency')),
                TextButton(
                  onPressed: () => showDialog<String>(
                      context: context,
                      builder: (BuildContext context) =>
                          const MidMarketDialog()),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Mid-market rates ',
                        style: TextStyle(color: Colors.grey.shade500),
                      ),
                      Icon(
                        Icons.info_outline,
                        color: Colors.grey.shade500,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget buildCurrencyListItem(int index, Currency currency) {
    return SingleChildScrollView(
      key: ValueKey(currency),
      child: Slidable(
        key: ValueKey(currency),
        endActionPane: ActionPane(
          extentRatio: 0.18,
          dismissible: DismissiblePane(
            onDismissed: () => onDismissed(index),
            closeOnCancel: true,
            confirmDismiss: () async {
              return currencies.length > 2;
            },
          ),
          motion: const BehindMotion(),
          children: [
            SlidableAction(
              key: ValueKey(currency),
              onPressed: (context) =>
                  currencies.length > 2 ? onDismissed(index) : {},
              backgroundColor: Colors.red.shade900,
              foregroundColor: Colors.white,
              icon: Icons.delete_outline,
              label: 'Delete',
              borderRadius:
                  const BorderRadius.horizontal(right: Radius.circular(8)),
            ),
          ],
        ),
        child: InkWell(
          onTap: () => onCurrencySelected(currency, index),
          child: Container(
            constraints: const BoxConstraints(minHeight: 75),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(
                    color: index == _selectedIndex
                        ? Colors.blue.shade700
                        : Colors.grey.shade200,
                    width: 2.0),
              ),
              child: Padding(
                padding: const EdgeInsets.only(left: 20),
                child: IntrinsicHeight(
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10.0),
                        child: SvgPicture.asset(
                          'assets/symbols/${currency.image}',
                          width: 22.0,
                          height: 22.0,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Text(currency.code,
                          style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(width: 20),
                      Expanded(
                          child: _selectedIndex != index
                              ? Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      '${symbolText(context, currency)} ${titleText(context, currency)}',
                                      style: const TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600),
                                      textAlign: TextAlign.right,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      subtitleText(context, currency),
                                      style: TextStyle(
                                          color: Colors.grey.shade700),
                                      textAlign: TextAlign.right,
                                    ),
                                  ],
                                )
                              : Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const SizedBox(width: 5),
                                    IntrinsicWidth(
                                      child: TextFormField(
                                        initialValue:
                                            titleText(context, currency),
                                        //controller: _rateController,
                                        keyboardType: TextInputType.number,
                                        textAlign: TextAlign.right,
                                        style: const TextStyle(fontSize: 18),
                                        decoration: InputDecoration(
                                            border: InputBorder.none,
                                            prefix: Text(
                                              '${symbolText(context, currency)} ',
                                              style: const TextStyle(
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.w700),
                                            )),
                                        textInputAction: TextInputAction.done,
                                        onFieldSubmitted: (value) =>
                                            setState(() {
                                          _amount = double.parse(value);
                                        }),
                                      ),
                                    ),
                                  ],
                                )),
                      const SizedBox(width: 10),
                      VerticalDivider(
                        width: 2,
                        thickness: 1,
                        color: Colors.grey.shade300,
                      ),
                      IconButton(
                          padding: EdgeInsets.zero,
                          onPressed: () => bottomSheetMenu(index),
                          iconSize: 30.0,
                          icon: const Icon(Icons.more_vert_outlined)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String deciemalText(BuildContext context, Currency currency,
      {double amount = 1.0}) {
    final Locale locale = Localizations.localeOf(context);
    final double rate = getCurrencyRate(currency) * amount;
    var formator = NumberFormat.decimalPattern(locale.toString());
    return formator.format(rate);
  }

  String symbolText(BuildContext context, Currency currency) {
    final Locale locale = Localizations.localeOf(context);
    var formator = NumberFormat.simpleCurrency(
        locale: locale.toString(), name: currency.code);
    return formator.currencySymbol;
  }

  String titleText(BuildContext context, Currency currency) {
    return deciemalText(context, currency, amount: _amount);
  }

  String subtitleText(BuildContext context, Currency currency) {
    final baseCurrency = currencies[_selectedIndex];
    final String rate = deciemalText(context, currency);
    return '1 ${baseCurrency.code} = $rate ${currency.code}';
  }

  Future<void> bottomSheetMenu(int index) {
    return showModalBottomSheet<void>(
        context: context,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        )),
        builder: (context) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.keyboard_arrow_up),
                  title: const Text('Pin to top'),
                  onTap: () => {
                    onReorder(index, 0),
                    Navigator.of(context).pop(context),
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.show_chart),
                  title: const Text('View charts'),
                  onTap: () => onReorder(index, 0),
                )
              ],
            ));
  }

  double getCurrencyRate(Currency currency) {
    var baseCurrency = currencies[_selectedIndex];
    double rate = _provider.rates[currency.code] ?? 1.0;
    double baseRate = _provider.rates[baseCurrency.code] ?? 1.0;

    return rate / baseRate;
  }

  void navigateToCurrencyPage(BuildContext context) async {
    final List<Currency> currencies = await Navigator.of(context).push(
        MaterialPageRoute(
            builder: (context) =>
                CurrencyPage(currencies: List.of(this.currencies))));

    setState(() => this.currencies = currencies);
  }

  void refreshRates() {
    _provider.updateRates();
  }

  void onReorder(int index, int newIndex) => setState(() {
        if (index < newIndex) newIndex -= 1;

        final currency = currencies.removeAt(index);
        currencies.insert(newIndex, currency);

        if (_selectedIndex == index) {
          _selectedIndex = newIndex;
        } else if (newIndex >= _selectedIndex && index < _selectedIndex) {
          --_selectedIndex;
        } else if (newIndex <= _selectedIndex && index > _selectedIndex) {
          ++_selectedIndex;
        }
      });

  void onDismissed(int index) {
    setState(() {
      if (_selectedIndex == index) _selectedIndex = 0;
      currencies.removeAt(index);
    });
  }

  void onCurrencySelected(Currency currency, int index) {
    double amount = getCurrencyRate(currency) * _amount;
    setState(() {
      _selectedIndex = index;
      _amount = amount;
    });
  }
}
