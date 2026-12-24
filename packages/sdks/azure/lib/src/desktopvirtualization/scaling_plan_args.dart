// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scaling_plan_host_pool.dart';
import 'scaling_plan_schedule.dart';

/// {@template pulumi_desktopvirtualization_scaling_plan_scaling_plan_args_doc}
/// The set of arguments for ScalingPlan.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_scaling_plan_scaling_plan_args_doc}
class const ScalingPlanArgs({
  /// A description of the Scaling Plan.
  final pulumi.Input<String?>? description,

  /// The name of the tag associated with the VMs you want to exclude from autoscaling.
  final pulumi.Input<String?>? exclusionTag,

  /// Friendly name of the Scaling Plan.
  final pulumi.Input<String?>? friendlyName,

  /// One or more `hostPool` blocks as defined below.
  final pulumi.Input<List<ScalingPlanHostPool>?>? hostPools,

  /// The Azure Region where the Virtual Desktop Scaling Plan should exist. Changing this forces a new Virtual Desktop Scaling Plan to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Virtual Desktop Scaling Plan . Changing this forces a new Virtual Desktop Scaling Plan to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Virtual Desktop Scaling Plan should exist. Changing this forces a new Virtual Desktop Scaling Plan to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// One or more `schedule` blocks as defined below.
  required final pulumi.Input<List<ScalingPlanSchedule>> schedules,

  /// A mapping of tags which should be assigned to the Virtual Desktop Scaling Plan .
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the Time Zone which should be used by the Scaling Plan for time based events, [the possible values are defined here](https://jackstromberg.com/2017/01/list-of-time-zones-consumed-by-azure/).
  required final pulumi.Input<String> timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'exclusionTag': ?exclusionTag,
      'friendlyName': ?friendlyName,
      'hostPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScalingPlanHostPool>,
            List<Map<String, dynamic>>
          >(
            hostPools,
            (value) =>
                pulumi.Input.encodeList<
                  ScalingPlanHostPool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'schedules':
          pulumi.Input.mapInputValue<
            List<ScalingPlanSchedule>,
            List<Map<String, dynamic>>
          >(
            schedules,
            (value) =>
                pulumi.Input.encodeList<
                  ScalingPlanSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'timeZone': timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      exclusionTag: pulumi.decodeOptionalInput(
        map['exclusionTag'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptionalInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hostPools: pulumi.decodeOptionalInput(
        map['hostPools'],
        (value) => pulumi.decodeObjectList(value, ScalingPlanHostPool.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schedules: pulumi.decodeInput(
        map['schedules'],
        (value) => pulumi.decodeObjectList(value, ScalingPlanSchedule.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeZone: pulumi.decodeInput(map['timeZone'], pulumi.decodeString),
    );
  }
}
