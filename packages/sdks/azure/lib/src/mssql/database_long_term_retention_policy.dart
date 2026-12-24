// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseLongTermRetentionPolicy({
  /// Specifies if the backups are immutable. Defaults to `false`.
  final pulumi.Input<bool?>? immutableBackupsEnabled,

  /// The monthly retention policy for an LTR backup in an ISO 8601 format. Valid value is between 1 to 120 months. e.g. `P1Y`, `P1M`, `P4W` or `P30D`. Defaults to `PT0S`.
  final pulumi.Input<String?>? monthlyRetention,

  /// The week of year to take the yearly backup. Value has to be between `1` and `52`.
  final pulumi.Input<int?>? weekOfYear,

  /// The weekly retention policy for an LTR backup in an ISO 8601 format. Valid value is between 1 to 520 weeks. e.g. `P1Y`, `P1M`, `P1W` or `P7D`. Defaults to `PT0S`.
  final pulumi.Input<String?>? weeklyRetention,

  /// The yearly retention policy for an LTR backup in an ISO 8601 format. Valid value is between 1 to 10 years. e.g. `P1Y`, `P12M`, `P52W` or `P365D`. Defaults to `PT0S`.
  final pulumi.Input<String?>? yearlyRetention,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'immutableBackupsEnabled': ?immutableBackupsEnabled,
      'monthlyRetention': ?monthlyRetention,
      'weekOfYear': ?weekOfYear,
      'weeklyRetention': ?weeklyRetention,
      'yearlyRetention': ?yearlyRetention,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      immutableBackupsEnabled: pulumi.decodeOptionalInput(
        map['immutableBackupsEnabled'],
        pulumi.decodeBool,
      ),
      monthlyRetention: pulumi.decodeOptionalInput(
        map['monthlyRetention'],
        pulumi.decodeString,
      ),
      weekOfYear: pulumi.decodeOptionalInput(
        map['weekOfYear'],
        pulumi.decodeInt,
      ),
      weeklyRetention: pulumi.decodeOptionalInput(
        map['weeklyRetention'],
        pulumi.decodeString,
      ),
      yearlyRetention: pulumi.decodeOptionalInput(
        map['yearlyRetention'],
        pulumi.decodeString,
      ),
    );
  }
}
