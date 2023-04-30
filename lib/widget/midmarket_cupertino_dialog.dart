import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MidMarketCupertinoDialog extends StatelessWidget {
  const MidMarketCupertinoDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: const Align(
        alignment: Alignment.centerLeft,
        child: Text('Mid-Market Rate',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500)),
      ),
      content: Align(
        alignment: Alignment.centerLeft,
        child: Text(
            'The mid-market rate is the mid-point between the '
            'rate currency can be bought or sold at. These '
            'rate are not available to customers... not even '
            'this app can buy currency at this rate',
            style: TextStyle(fontSize: 20, color: Colors.grey.shade600)),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(
            'Got it',
            style: TextStyle(fontSize: 22.0, color: Colors.blue.shade700),
          ),
        ),
      ],
    );
  }
}
