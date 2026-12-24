// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents temporal aggregation settings.
class const TemporalAggregation({
  /// Type of temporal aggregation.
  required final pulumi.Input<dynamic> type,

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
      type: pulumi.decodeInput(map['type'], (value) => value),
      windowSizeMinutes: pulumi.decodeOptionalInput(
        map['windowSizeMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
