// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Patch schedule entry for a Premium Redis Cache.
class const ScheduleEntryResponse({
  /// Day of the week when a cache can be patched.
  required final pulumi.Input<String> dayOfWeek,

  /// ISO8601 timespan specifying how much time cache patching can take.
  final pulumi.Input<String?>? maintenanceWindow,

  /// Start hour after which cache patching can start.
  required final pulumi.Input<int> startHourUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'maintenanceWindow': ?maintenanceWindow,
      'startHourUtc': startHourUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      maintenanceWindow: pulumi.decodeOptionalInput(
        map['maintenanceWindow'],
        pulumi.decodeString,
      ),
      startHourUtc: pulumi.decodeInput(map['startHourUtc'], pulumi.decodeInt),
    );
  }
}
