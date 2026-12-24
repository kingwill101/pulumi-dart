// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VirtualMachineAutoPatching({
  /// The day of week to apply the patch on. Possible values are `Monday`, `Tuesday`, `Wednesday`, `Thursday`, `Friday`, `Saturday` and `Sunday`.
  required final pulumi.Input<String> dayOfWeek,

  /// The size of the Maintenance Window in minutes.
  required final pulumi.Input<int> maintenanceWindowDurationInMinutes,

  /// The Hour, in the Virtual Machine Time-Zone when the patching maintenance window should begin.
  required final pulumi.Input<int> maintenanceWindowStartingHour,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeek': dayOfWeek,
      'maintenanceWindowDurationInMinutes': maintenanceWindowDurationInMinutes,
      'maintenanceWindowStartingHour': maintenanceWindowStartingHour,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeek: pulumi.decodeInput(map['dayOfWeek'], pulumi.decodeString),
      maintenanceWindowDurationInMinutes: pulumi.decodeInput(
        map['maintenanceWindowDurationInMinutes'],
        pulumi.decodeInt,
      ),
      maintenanceWindowStartingHour: pulumi.decodeInput(
        map['maintenanceWindowStartingHour'],
        pulumi.decodeInt,
      ),
    );
  }
}
