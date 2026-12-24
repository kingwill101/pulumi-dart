// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents temporal aggregation settings.
class const TemporalAggregationResponse({
  /// Type of temporal aggregation.
  required final pulumi.Input<String> type,

  /// Time window size for aggregation, in minutes.
  final pulumi.Input<int?>? windowSizeMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type': type,
      'windowSizeMinutes': ?windowSizeMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      windowSizeMinutes: pulumi.decodeOptionalInput(
        map['windowSizeMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
