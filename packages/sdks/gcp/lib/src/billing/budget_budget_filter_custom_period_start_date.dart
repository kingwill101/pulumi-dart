// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BudgetBudgetFilterCustomPeriodStartDate({
  /// Day of a month. Must be from 1 to 31 and valid for the year and month.
  required final pulumi.Input<int> day,

  /// Month of a year. Must be from 1 to 12.
  required final pulumi.Input<int> month,

  /// Year of the date. Must be from 1 to 9999.
  required final pulumi.Input<int> year,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'day': day, 'month': month, 'year': year};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeInput(map['day'], pulumi.decodeInt),
      month: pulumi.decodeInput(map['month'], pulumi.decodeInt),
      year: pulumi.decodeInput(map['year'], pulumi.decodeInt),
    );
  }
}
