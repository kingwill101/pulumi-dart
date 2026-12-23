// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class AlertRuleTelemetryRuleNoData {
  /// State to report when an evaluation returns no data. Valid values: `OK`, `WARNING`, `CRITICAL`, `NODATA`.
  final pulumi.Input<String> treatAs;

  /// Creates a new [AlertRuleTelemetryRuleNoData].
  /// [treatAs] State to report when an evaluation returns no data. Valid values: `OK`, `WARNING`, `CRITICAL`, `NODATA`.
  const AlertRuleTelemetryRuleNoData({
    required this.treatAs,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'treatAs': treatAs,
    };
  }

  factory AlertRuleTelemetryRuleNoData.fromMap(Map<String, dynamic> map) {
    return AlertRuleTelemetryRuleNoData(
      treatAs: pulumi.Input.fromValue(map['treatAs'] as String),
    );
  }
}
