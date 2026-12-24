// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Maintenance window properties of a server.
class MaintenanceWindowResponse {
  /// Indicates whether custom window is enabled or disabled.
  final pulumi.Input<String?>? customWindow;

  /// Day of the week to be used for maintenance window.
  final pulumi.Input<int?>? dayOfWeek;

  /// Start hour to be used for maintenance window.
  final pulumi.Input<int?>? startHour;

  /// Start minute to be used for maintenance window.
  final pulumi.Input<int?>? startMinute;

  /// Creates a new [MaintenanceWindowResponse].
  /// [customWindow] Indicates whether custom window is enabled or disabled.
  /// [dayOfWeek] Day of the week to be used for maintenance window.
  /// [startHour] Start hour to be used for maintenance window.
  /// [startMinute] Start minute to be used for maintenance window.
  new({
    pulumi.Input<String?>? customWindow,
    pulumi.Input<int?>? dayOfWeek,
    pulumi.Input<int?>? startHour,
    pulumi.Input<int?>? startMinute,
  }) : customWindow = customWindow ?? pulumi.Input.fromValue('Disabled'),
       dayOfWeek = dayOfWeek ?? pulumi.Input.fromValue(0),
       startHour = startHour ?? pulumi.Input.fromValue(0),
       startMinute = startMinute ?? pulumi.Input.fromValue(0);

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
