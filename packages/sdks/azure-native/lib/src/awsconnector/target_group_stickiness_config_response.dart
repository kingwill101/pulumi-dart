// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of TargetGroupStickinessConfig
class const TargetGroupStickinessConfigResponse({
  /// The time period, in seconds, during which requests from a client should be routed to the same target group. The range is 1-604800 seconds (7 days).
  final pulumi.Input<int?>? durationSeconds,

  /// Indicates whether target group stickiness is enabled.
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'durationSeconds': ?durationSeconds,
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      durationSeconds: pulumi.decodeOptionalInput(
        map['durationSeconds'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
