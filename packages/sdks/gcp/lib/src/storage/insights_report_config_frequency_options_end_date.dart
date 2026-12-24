// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InsightsReportConfigFrequencyOptionsEndDate({
  /// The day of the month to stop generating inventory reports.
  required final pulumi.Input<int> day,

  /// The month to stop generating inventory reports.
  required final pulumi.Input<int> month,

  /// The year to stop generating inventory reports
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
