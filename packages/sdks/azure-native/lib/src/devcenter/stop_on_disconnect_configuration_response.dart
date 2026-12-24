// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Stop on disconnect configuration settings for Dev Boxes created in this pool.
class const StopOnDisconnectConfigurationResponse({
  /// The specified time in minutes to wait before stopping a Dev Box once disconnect is detected.
  final pulumi.Input<int?>? gracePeriodMinutes,

  /// Whether the feature to stop the Dev Box on disconnect once the grace period has lapsed is enabled.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gracePeriodMinutes': ?gracePeriodMinutes,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gracePeriodMinutes: pulumi.decodeOptionalInput(
        map['gracePeriodMinutes'],
        pulumi.decodeInt,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
