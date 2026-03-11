import 'package:flutter_test/flutter_test.dart';
import 'package:zen_quote/quote_model.dart';

void main() {
  test('Quote model parsing', () {
    final Map<String, dynamic> testData = {
      'q': 'All problems are illusions of the mind.',
      'a': 'Eckhart Tolle',
    };

    final quote = Quote.fromJson(testData);

    expect(quote.content, 'All problems are illusions of the mind.');
    expect(quote.author, 'Eckhart Tolle');
  });
}
