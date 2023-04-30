import 'package:currency_rates/model/currency.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CurrencyListTile extends StatelessWidget {
  final Currency currency;
  final bool isSelected;
  final ValueChanged<Currency> onSelectedCurrency;

  const CurrencyListTile({
    super.key,
    required this.currency,
    required this.isSelected,
    required this.onSelectedCurrency,
  });

  @override
  Widget build(BuildContext context) {
    final urlImage = 'assets/symbols/${currency.image}';
    return ListTile(
      onTap: () => onSelectedCurrency(currency),
      contentPadding: const EdgeInsets.fromLTRB(25, 0.0, 25, 0.0),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(12.0),
        child: SvgPicture.asset(
          urlImage,
          width: 24,
          height: 24,
          fit: BoxFit.cover,
        ),
      ),
      shape: Border(
          bottom: BorderSide(
        width: 1.0,
        color: Theme.of(context).dividerColor,
      )),
      title: Text.rich(
        TextSpan(
          style: Theme.of(context).textTheme.titleMedium,
          children: <TextSpan>[
            TextSpan(
                text: '${currency.code}  -  ',
                style: const TextStyle(color: Colors.black)),
            TextSpan(
                text: currency.description,
                style: const TextStyle(color: Colors.black54)),
          ],
        ),
      ),
      trailing: isSelected
          ? Icon(
              Icons.check,
              color: Colors.blue.shade900,
              size: 26,
            )
          : null,
    );
  }
}
