class ProcessNumbersUseCase {
  List<int> execute(List<int> rowInput) {
    final List<int> uniqueNumbers = [];
    for (int i = 0; i < rowInput.length; i++) {
      bool isDuplicate = false;
      for (int j = 0; j < uniqueNumbers.length; j++) {
        if (rowInput[i] == uniqueNumbers[j]) {
          isDuplicate = true;
          break;
        }
      }
      if (!isDuplicate) {
        uniqueNumbers.add(rowInput[i]);
      }
    }
    final int length = uniqueNumbers.length;
    for (int i = 0; i < length - 1; i++) {
      for (int j = 0; j < length - i - 1; j++) {
        if (uniqueNumbers[j] > uniqueNumbers[j + 1]) {
          final int temp = uniqueNumbers[j];
          uniqueNumbers[j] = uniqueNumbers[j + 1];
          uniqueNumbers[j + 1] = temp;
        }
      }
    }
    return uniqueNumbers;
  }
}
