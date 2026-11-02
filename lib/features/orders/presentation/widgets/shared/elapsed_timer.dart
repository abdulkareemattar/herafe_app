import 'dart:async';

import 'package:flutter/material.dart';
import 'package:harafi/features/orders/presentation/utils/order_ui_formatters.dart';

class ElapsedTimer extends StatefulWidget {
  const ElapsedTimer({
    super.key,
    required this.startTime,
    this.style,
  });

  final DateTime startTime;
  final TextStyle? style;

  @override
  State<ElapsedTimer> createState() => _ElapsedTimerState();
}

class _ElapsedTimerState extends State<ElapsedTimer> {
  late final ValueNotifier<String> _value;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _value = ValueNotifier<String>(_buildText());
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      _value.value = _buildText();
    });
  }

  @override
  void didUpdateWidget(covariant ElapsedTimer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.startTime != widget.startTime) {
      _value.value = _buildText();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _value.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: _value,
      builder: (context, value, _) {
        return Text(value, style: widget.style);
      },
    );
  }

  String _buildText() {
    return OrderUiFormatters.formatElapsed(widget.startTime);
  }
}
