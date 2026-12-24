// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_devcenter_schedule_args_doc}
/// The set of arguments for Schedule.
/// {@endtemplate}
/// {@macro pulumi_devcenter_schedule_args_doc}
class const ScheduleArgs({
  /// The frequency of this scheduled task.
  required final pulumi.Input<dynamic> frequency,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Name of the pool.
  required final pulumi.Input<String> poolName,

  /// The name of the project.
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the schedule that uniquely identifies it.
  final pulumi.Input<String?>? scheduleName,

  /// Indicates whether or not this scheduled task is enabled.
  final pulumi.Input<dynamic>? state,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The target time to trigger the action. The format is HH:MM.
  required final pulumi.Input<String> time,

  /// The IANA timezone id at which the schedule should execute.
  required final pulumi.Input<String> timeZone,

  /// The maximum number of resources to return from the operation. Example: '$top=10'.
  final pulumi.Input<int?>? top,

  /// Supported type this scheduled task represents.
  required final pulumi.Input<dynamic> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency': frequency,
      'location': ?location,
      'poolName': poolName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
      'scheduleName': ?scheduleName,
      'state': ?state,
      'tags': ?tags,
      'time': time,
      'timeZone': timeZone,
      'top': ?top,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeInput(map['frequency'], (value) => value),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      poolName: pulumi.decodeInput(map['poolName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scheduleName: pulumi.decodeOptionalInput(
        map['scheduleName'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      time: pulumi.decodeInput(map['time'], pulumi.decodeString),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
      top: pulumi.decodeOptionalInput(map['top'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], (value) => value),
    );
  }
}
