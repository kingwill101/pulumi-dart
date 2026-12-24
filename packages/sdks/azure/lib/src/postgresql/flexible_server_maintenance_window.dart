// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlexibleServerMaintenanceWindow({
  /// The day of week for maintenance window, where the week starts on a Sunday, i.e. Sunday = `0`, Monday = `1`. Defaults to `0`.
  final pulumi.Input<int?>? dayOfWeek,

  /// The start hour for maintenance window. Defaults to `0`.
  final pulumi.Input<int?>? startHour,

  /// The start minute for maintenance window. Defaults to `0`.
  ///
  /// &gt; **Note:** The specified `maintenanceWindow` is always defined in UTC time. When unspecified, the maintenance window falls back to the default [system-managed](https://learn.microsoft.com/en-us/azure/postgresql/flexible-server/how-to-maintenance-portal#specify-maintenance-schedule-options).
  final pulumi.Input<int?>? startMinute,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': ?dayOfWeek,
      'startHour': ?startHour,
      'startMinute': ?startMinute,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeOptionalInput(map['dayOfWeek'], pulumi.decodeInt),
      startHour: pulumi.decodeOptionalInput(map['startHour'], pulumi.decodeInt),
      startMinute: pulumi.decodeOptionalInput(
        map['startMinute'],
        pulumi.decodeInt,
      ),
    );
  }
}
