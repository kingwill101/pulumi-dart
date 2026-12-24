// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Schedule settings for regular cluster updates.
class const ServerGroupClusterMaintenanceWindowResponse({
  /// Indicates whether custom maintenance window is enabled or not.
  final pulumi.Input<String?>? customWindow,

  /// Preferred day of the week for maintenance window.
  final pulumi.Input<int?>? dayOfWeek,

  /// Start hour within preferred day of the week for maintenance window.
  final pulumi.Input<int?>? startHour,

  /// Start minute within the start hour for maintenance window.
  final pulumi.Input<int?>? startMinute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customWindow': ?customWindow,
      'dayOfWeek': ?dayOfWeek,
      'startHour': ?startHour,
      'startMinute': ?startMinute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customWindow: pulumi.decodeOptionalInput(
        map['customWindow'],
        pulumi.decodeString,
      ),
      dayOfWeek: pulumi.decodeOptionalInput(map['dayOfWeek'], pulumi.decodeInt),
      startHour: pulumi.decodeOptionalInput(map['startHour'], pulumi.decodeInt),
      startMinute: pulumi.decodeOptionalInput(
        map['startMinute'],
        pulumi.decodeInt,
      ),
    );
  }
}
