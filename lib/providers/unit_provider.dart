import 'package:flutter_riverpod/flutter_riverpod.dart';

class UnitNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setFahrenheit(bool value) {
    state = value;
  }
}

final fahrenheitProvider = NotifierProvider<UnitNotifier, bool>(
  UnitNotifier.new,
);
