import 'package:flutter/foundation.dart';
import '../../domain/usecases/process_numbers_usecase.dart';

class DartTaskProvider extends ChangeNotifier {
  final DartNumbersUseCase _dartNumbersUseCase;

  DartTaskProvider(this._dartNumbersUseCase);

  List<int> _rawInput = [9, 7, 6, 5, 9, 3, 4, 4, 2];

  List<int> get rawInput => _rawInput;

  List<int> _processedOutput = [];

  List<int> get processedOutput => _processedOutput;

  void processRawString(String text) {
    final List<String> items = text.split(',');
    final List<int> parsedList = [];

    for (int i = 0; i < items.length; i++) {
      final String trimmed = items[i].trim();
      final int? number = int.tryParse(trimmed);
      if (number != null) {
        parsedList.add(number);
      }
    }

    _rawInput = parsedList;
    _processedOutput = _dartNumbersUseCase.execute(_rawInput);
    notifyListeners();
  }

  void executeDefaultTask() {
    _processedOutput = _dartNumbersUseCase.execute(_rawInput);
    notifyListeners();
  }
}
