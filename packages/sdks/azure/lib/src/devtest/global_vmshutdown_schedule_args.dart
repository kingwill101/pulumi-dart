// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'global_vmshutdown_schedule_notification_settings.dart';

/// {@template pulumi_devtest_global_vmshutdown_schedule_global_vmshutdown_schedule_args_doc}
/// The set of arguments for GlobalVMShutdownSchedule.
/// {@endtemplate}
/// {@macro pulumi_devtest_global_vmshutdown_schedule_global_vmshutdown_schedule_args_doc}
class const GlobalVMShutdownScheduleArgs({
  /// The time each day when the schedule takes effect. Must match the format HHmm where HH is 00-23 and mm is 00-59 (e.g. 0930, 2300, etc.)
  required final pulumi.Input<String> dailyRecurrenceTime,

  /// Whether to enable the schedule. Possible values are `true` and `false`. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The location where the schedule is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The notification setting of a schedule. A `notificationSettings` block as defined below.
  required final pulumi.Input<GlobalVMShutdownScheduleNotificationSettings>
  notificationSettings,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The time zone ID (e.g. Pacific Standard time). Refer to this guide for a [full list of accepted time zone names](https://jackstromberg.com/2017/01/list-of-time-zones-consumed-by-azure/).
  required final pulumi.Input<String> timezone,

  /// The resource ID of the target ARM-based Virtual Machine. Changing this forces a new resource to be created.
  required final pulumi.Input<String> virtualMachineId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailyRecurrenceTime': dailyRecurrenceTime,
      'enabled': ?enabled,
      'location': ?location,
      'notificationSettings':
          pulumi.Input.mapInputValue<
            GlobalVMShutdownScheduleNotificationSettings,
            Map<String, dynamic>
          >(notificationSettings, (value) => value.toMap()),
      'tags': ?tags,
      'timezone': timezone,
      'virtualMachineId': virtualMachineId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailyRecurrenceTime: pulumi.decodeInput(
        map['dailyRecurrenceTime'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      notificationSettings: pulumi.decodeObjectInput(
        map['notificationSettings'],
        GlobalVMShutdownScheduleNotificationSettings.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timezone: pulumi.decodeInput(map['timezone'], pulumi.decodeString),
      virtualMachineId: pulumi.decodeInput(
        map['virtualMachineId'],
        pulumi.decodeString,
      ),
    );
  }
}
