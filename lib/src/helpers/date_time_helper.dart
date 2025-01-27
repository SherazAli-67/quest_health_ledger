import 'package:intl/intl.dart';

class DateTimeHelper {
  static String getLedgerFastDate(DateTime endDateTime){
    DateFormat dateFormat = DateFormat('MMM d, yyyy');

    return dateFormat.format(endDateTime);
  }
}