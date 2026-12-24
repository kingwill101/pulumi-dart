// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Maintenance window of a server.
class const MaintenanceWindowResponse({
  /// indicates whether custom window is enabled or disabled
  final pulumi.Input<String?>? customWindow,

  /// day of week for maintenance window
  final pulumi.Input<int?>? dayOfWeek,

  /// start hour for maintenance window
  final pulumi.Input<int?>? startHour,

  /// start minute for maintenance window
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
