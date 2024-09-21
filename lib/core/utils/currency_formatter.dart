import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final formatCurrency =
      NumberFormat.simpleCurrency(locale: 'ID_id', decimalDigits: 0);
}
