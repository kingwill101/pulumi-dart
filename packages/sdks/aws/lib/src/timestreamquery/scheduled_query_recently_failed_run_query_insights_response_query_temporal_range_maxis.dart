// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduledQueryRecentlyFailedRunQueryInsightsResponseQueryTemporalRangeMaxis({
  /// ARN of the table which is queried with the largest time range.
  final pulumi.Input<String?>? tableArn,

  /// Maximum duration in nanoseconds between the start and end of the query.
  final pulumi.Input<int?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tableArn': ?tableArn, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tableArn: pulumi.decodeOptionalInput(
        map['tableArn'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeInt),
    );
  }
}
