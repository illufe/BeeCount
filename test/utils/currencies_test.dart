import 'package:flutter_test/flutter_test.dart';
import 'package:beecount/utils/currencies.dart';

void main() {
  group('currencies 全量 ISO 4217', () {
    test('覆盖全部币种且含 issue#273 请求的 KES/XAF/XOF', () {
      expect(kCurrencyCodes.length, 152);
      expect(kCurrencyCodes, containsAll(['KES', 'XAF', 'XOF', 'XAU']));
      // 原有主流币种仍在
      expect(kCurrencyCodes, containsAll(['CNY', 'USD', 'EUR', 'JPY', 'GBP']));
    });

    test('code 无重复', () {
      expect(kCurrencyCodes.toSet().length, kCurrencyCodes.length);
    });

    test('英文名兜底表覆盖长尾币种,未知 code 回退自身', () {
      expect(currencyEnglishName('KES'), 'Kenyan Shilling');
      expect(currencyEnglishName('XOF'), 'West African CFA Franc');
      expect(currencyEnglishName('kes'), 'Kenyan Shilling'); // 大小写不敏感
      expect(currencyEnglishName('ZZZ'), 'ZZZ'); // 未知回退 code
    });

    test('符号:已知币种给符号,长尾币种回退 code', () {
      expect(getCurrencySymbol('USD'), '\$');
      expect(getCurrencySymbol('CNY'), '¥');
      expect(getCurrencySymbol('KES'), 'KSh');
      expect(getCurrencySymbol('BWP'), 'BWP'); // 无专属符号,回退 code
      expect(getCurrencySymbol('XAU'), 'XAU');
      expect(getCurrencySymbol('ZZZ'), 'ZZZ'); // 未知回退 code
    });

    test('XAU uses troy-ounce native unit', () {
      expect(xauToGrams(gramsToXau(80)), closeTo(80, 1e-9));
      expect(xauToGrams(1), closeTo(31.1034768, 1e-9));
    });
  });
}
