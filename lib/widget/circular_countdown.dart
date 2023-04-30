import 'package:currency_rates/provider/currency_rates_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CircularCountdown extends StatefulWidget {
  final int duration;
  final VoidCallback onComplete;
  const CircularCountdown({
    super.key,
    required this.duration,
    required this.onComplete,
  });

  @override
  State<CircularCountdown> createState() => _CircularCountdownState();
}

class _CircularCountdownState extends State<CircularCountdown>
    with TickerProviderStateMixin {
  int _counter = 0;
  String _previousUpdate = '';
  late int _duration;
  late AnimationController _controller;
  double? _value;

  @override
  initState() {
    super.initState();
    _duration = widget.duration;
    _counter = _duration;
    _value = null;

    _controller = AnimationController(
      /// [AnimationController]s can be created with `vsync: this` because of
      /// [TickerProviderStateMixin].
      vsync: this,
      duration: Duration(seconds: _duration),
    )
      ..addListener(() {
        int current = (_controller.value * _duration).round();
        setState(() {
          _counter = current;
          if (_controller.isAnimating) {
            _value = _controller.value;
          } else {
            _value = null;
          }
        });
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          widget.onComplete();
          _controller.stop();
          _controller.reset();
        }
      });

    if (!_controller.isCompleted) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CurrencyRatesProvider>(context);
    if (_previousUpdate != provider.lastUpdate) {
      _previousUpdate = provider.lastUpdate;
      _controller.reset();
      _controller.forward(from: 0.0);
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 5, 5),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Row(
          children: [
            SizedBox(
              width: 30,
              height: 30,
              child: Stack(
                alignment: AlignmentDirectional.center,
                fit: StackFit.expand,
                clipBehavior: Clip.antiAlias,
                children: [
                  CircularProgressIndicator(
                    value: _value,
                    strokeWidth: 3,
                  ),
                  Center(
                    child: _controller.isAnimating
                        ? Text(
                            '${_duration - _counter}',
                          )
                        : null,
                  )
                ],
              ),
            ),
            const SizedBox(
              width: 15,
            ),
            Text(
              provider.lastUpdate,
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            )
          ],
        ),
      ),
    );
  }
}
