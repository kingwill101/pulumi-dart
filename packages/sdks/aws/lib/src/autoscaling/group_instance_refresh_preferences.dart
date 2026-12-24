// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_instance_refresh_preferences_alarm_specification.dart';

class const GroupInstanceRefreshPreferences({
  /// Alarm Specification for Instance Refresh.
  final pulumi.Input<GroupInstanceRefreshPreferencesAlarmSpecification?>?
  alarmSpecification,

  /// Automatically rollback if instance refresh fails. Defaults to `false`. This option may only be set to `true` when specifying a `launchTemplate` or `mixedInstancesPolicy`.
  final pulumi.Input<bool?>? autoRollback,

  /// Number of seconds to wait after a checkpoint. Defaults to `3600`.
  final pulumi.Input<String?>? checkpointDelay,

  /// List of percentages for each checkpoint. Values must be unique and in ascending order. To replace all instances, the final number must be `100`.
  final pulumi.Input<List<int>?>? checkpointPercentages,

  /// Number of seconds until a newly launched instance is configured and ready to use. Default behavior is to use the Auto Scaling group's health check grace period.
  final pulumi.Input<String?>? instanceWarmup,

  /// Amount of capacity in the Auto Scaling group that can be in service and healthy, or pending, to support your workload when an instance refresh is in place, as a percentage of the desired capacity of the Auto Scaling group. Values must be between `100` and `200`, defaults to `100`.
  final pulumi.Input<int?>? maxHealthyPercentage,

  /// Amount of capacity in the Auto Scaling group that must remain healthy during an instance refresh to allow the operation to continue, as a percentage of the desired capacity of the Auto Scaling group. Defaults to `90`.
  final pulumi.Input<int?>? minHealthyPercentage,

  /// Behavior when encountering instances protected from scale in are found. Available behaviors are `Refresh`, `Ignore`, and `Wait`. Default is `Ignore`.
  final pulumi.Input<String?>? scaleInProtectedInstances,

  /// Skip replacing instances that already have your desired configuration. Defaults to `false`.
  final pulumi.Input<bool?>? skipMatching,

  /// Behavior when encountering instances in the `Standby` state in are found. Available behaviors are `Terminate`, `Ignore`, and `Wait`. Default is `Ignore`.
  final pulumi.Input<String?>? standbyInstances,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alarmSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            GroupInstanceRefreshPreferencesAlarmSpecification,
            Map<String, dynamic>
          >(alarmSpecification, (value) => value.toMap()),
      'autoRollback': ?autoRollback,
      'checkpointDelay': ?checkpointDelay,
      'checkpointPercentages': ?checkpointPercentages,
      'instanceWarmup': ?instanceWarmup,
      'maxHealthyPercentage': ?maxHealthyPercentage,
      'minHealthyPercentage': ?minHealthyPercentage,
      'scaleInProtectedInstances': ?scaleInProtectedInstances,
      'skipMatching': ?skipMatching,
      'standbyInstances': ?standbyInstances,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarmSpecification: pulumi.decodeOptionalObjectInput(
        map['alarmSpecification'],
        GroupInstanceRefreshPreferencesAlarmSpecification.fromMap,
      ),
      autoRollback: pulumi.decodeOptionalInput(
        map['autoRollback'],
        pulumi.decodeBool,
      ),
      checkpointDelay: pulumi.decodeOptionalInput(
        map['checkpointDelay'],
        pulumi.decodeString,
      ),
      checkpointPercentages: pulumi.decodeOptionalInput(
        map['checkpointPercentages'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      instanceWarmup: pulumi.decodeOptionalInput(
        map['instanceWarmup'],
        pulumi.decodeString,
      ),
      maxHealthyPercentage: pulumi.decodeOptionalInput(
        map['maxHealthyPercentage'],
        pulumi.decodeInt,
      ),
      minHealthyPercentage: pulumi.decodeOptionalInput(
        map['minHealthyPercentage'],
        pulumi.decodeInt,
      ),
      scaleInProtectedInstances: pulumi.decodeOptionalInput(
        map['scaleInProtectedInstances'],
        pulumi.decodeString,
      ),
      skipMatching: pulumi.decodeOptionalInput(
        map['skipMatching'],
        pulumi.decodeBool,
      ),
      standbyInstances: pulumi.decodeOptionalInput(
        map['standbyInstances'],
        pulumi.decodeString,
      ),
    );
  }
}
