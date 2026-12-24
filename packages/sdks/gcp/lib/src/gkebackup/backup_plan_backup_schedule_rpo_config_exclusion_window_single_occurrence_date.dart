// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackupPlanBackupScheduleRpoConfigExclusionWindowSingleOccurrenceDate({
  /// Day of a month.
  final pulumi.Input<int?>? day,

  /// Month of a year.
  final pulumi.Input<int?>? month,

  /// Year of the date.
  final pulumi.Input<int?>? year,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'day': ?day, 'month': ?month, 'year': ?year};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      day: pulumi.decodeOptionalInput(map['day'], pulumi.decodeInt),
      month: pulumi.decodeOptionalInput(map['month'], pulumi.decodeInt),
      year: pulumi.decodeOptionalInput(map['year'], pulumi.decodeInt),
    );
  }
}
