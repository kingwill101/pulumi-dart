// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeployPolicyRuleRolloutRestrictionTimeWindowsOneTimeWindowEndDate({
  /// Day of a month. Must be from 1 to 31 and valid for the year and month.
  final pulumi.Input<int?>? day,

  /// Month of a year. Must be from 1 to 12.
  final pulumi.Input<int?>? month,

  /// Year of the date. Must be from 1 to 9999.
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
