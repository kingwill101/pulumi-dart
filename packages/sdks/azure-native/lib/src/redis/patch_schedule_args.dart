// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_entry.dart';

/// {@template pulumi_redis_patch_schedule_args_doc}
/// The set of arguments for PatchSchedule.
/// {@endtemplate}
/// {@macro pulumi_redis_patch_schedule_args_doc}
class const PatchScheduleArgs({
  /// The name of the RedisPatchSchedule
  final pulumi.Input<String?>? default_,

  /// The name of the redis cache.
  required final pulumi.Input<String> name,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// List of patch schedules for a Redis cache.
  required final pulumi.Input<List<ScheduleEntry>> scheduleEntries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': ?default_,
      'name': name,
      'resourceGroupName': resourceGroupName,
      'scheduleEntries':
          pulumi.Input.mapInputValue<
            List<ScheduleEntry>,
            List<Map<String, dynamic>>
          >(
            scheduleEntries,
            (value) =>
                pulumi.Input.encodeList<ScheduleEntry, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scheduleEntries: pulumi.decodeInput(
        map['scheduleEntries'],
        (value) => pulumi.decodeObjectList(value, ScheduleEntry.fromMap),
      ),
    );
  }
}
