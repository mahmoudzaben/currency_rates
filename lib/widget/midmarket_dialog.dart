import 'package:flutter/material.dart';

class MidMarketDialog extends StatelessWidget {
  const MidMarketDialog({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      //insetPadding: const EdgeInsets.symmetric(horizontal: 100),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(16.0, 20.0, 16.0, 4.0),
              child: Text('Mid-Market Rate',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
            ),
            //const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 4.0, 16.0, 16.0),
              child: Text(
                  'The mid-market rate is the mid-point between the '
                  'rate currency can be bought or sold at. These '
                  'rate are not available to customers... not even '
                  'this app can buy currency at this rate',
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade600)),
            ),
            Divider(
              height: 2,
              color: Colors.grey.shade700,
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: Text(
                    'Got it',
                    style:
                        TextStyle(fontSize: 18.0, color: Colors.blue.shade700),
                  ),
                ),
              ),
            ),
          ]),
    );
  }
}
