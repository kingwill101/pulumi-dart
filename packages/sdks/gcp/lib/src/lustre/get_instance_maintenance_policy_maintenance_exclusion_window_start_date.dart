// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceMaintenancePolicyMaintenanceExclusionWindowStartDate({
  /// Day of a month. Must be from 1 to 31 and valid for the year and month, or 0
  /// to specify a year by itself or a year and month where the day isn't
  /// significant.
  required final pulumi.Input<int> day,

  /// Month of a year. Must be from 1 to 12, or 0 to specify a year without a
  /// month and day.
  required final pulumi.Input<int> month,

  /// Year of the date. Must be from 1 to 9999, or 0 to specify a date without
  /// a year.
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
