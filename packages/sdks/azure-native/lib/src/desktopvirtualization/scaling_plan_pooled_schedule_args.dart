// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'time.dart';

/// {@template pulumi_desktopvirtualization_scaling_plan_pooled_schedule_args_doc}
/// The set of arguments for ScalingPlanPooledSchedule.
/// {@endtemplate}
/// {@macro pulumi_desktopvirtualization_scaling_plan_pooled_schedule_args_doc}
class const ScalingPlanPooledScheduleArgs({
  /// Set of days of the week on which this schedule is active.
  final pulumi.Input<List<dynamic>?>? daysOfWeek,

  /// Load balancing algorithm for off-peak period.
  final pulumi.Input<dynamic>? offPeakLoadBalancingAlgorithm,

  /// Starting time for off-peak period.
  final pulumi.Input<Time?>? offPeakStartTime,

  /// Load balancing algorithm for peak period.
  final pulumi.Input<dynamic>? peakLoadBalancingAlgorithm,

  /// Starting time for peak period.
  final pulumi.Input<Time?>? peakStartTime,

  /// Capacity threshold for ramp down period.
  final pulumi.Input<int?>? rampDownCapacityThresholdPct,

  /// Should users be logged off forcefully from hosts.
  final pulumi.Input<bool?>? rampDownForceLogoffUsers,

  /// Load balancing algorithm for ramp down period.
  final pulumi.Input<dynamic>? rampDownLoadBalancingAlgorithm,

  /// Minimum host percentage for ramp down period.
  final pulumi.Input<int?>? rampDownMinimumHostsPct,

  /// Notification message for users during ramp down period.
  final pulumi.Input<String?>? rampDownNotificationMessage,

  /// Starting time for ramp down period.
  final pulumi.Input<Time?>? rampDownStartTime,

  /// Specifies when to stop hosts during ramp down period.
  final pulumi.Input<dynamic>? rampDownStopHostsWhen,

  /// Number of minutes to wait to stop hosts during ramp down period.
  final pulumi.Input<int?>? rampDownWaitTimeMinutes,

  /// Capacity threshold for ramp up period.
  final pulumi.Input<int?>? rampUpCapacityThresholdPct,

  /// Load balancing algorithm for ramp up period.
  final pulumi.Input<dynamic>? rampUpLoadBalancingAlgorithm,

  /// Minimum host percentage for ramp up period.
  final pulumi.Input<int?>? rampUpMinimumHostsPct,

  /// Starting time for ramp up period.
  final pulumi.Input<Time?>? rampUpStartTime,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the scaling plan.
  required final pulumi.Input<String> scalingPlanName,

  /// The name of the ScalingPlanSchedule
  final pulumi.Input<String?>? scalingPlanScheduleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfWeek': ?daysOfWeek,
      'offPeakLoadBalancingAlgorithm': ?offPeakLoadBalancingAlgorithm,
      'offPeakStartTime':
          ?pulumi.Input.mapOptionalInputValue<Time, Map<String, dynamic>>(
            offPeakStartTime,
            (value) => value.toMap(),
          ),
      'peakLoadBalancingAlgorithm': ?peakLoadBalancingAlgorithm,
      'peakStartTime':
          ?pulumi.Input.mapOptionalInputValue<Time, Map<String, dynamic>>(
            peakStartTime,
            (value) => value.toMap(),
          ),
      'rampDownCapacityThresholdPct': ?rampDownCapacityThresholdPct,
      'rampDownForceLogoffUsers': ?rampDownForceLogoffUsers,
      'rampDownLoadBalancingAlgorithm': ?rampDownLoadBalancingAlgorithm,
      'rampDownMinimumHostsPct': ?rampDownMinimumHostsPct,
      'rampDownNotificationMessage': ?rampDownNotificationMessage,
      'rampDownStartTime':
          ?pulumi.Input.mapOptionalInputValue<Time, Map<String, dynamic>>(
            rampDownStartTime,
            (value) => value.toMap(),
          ),
      'rampDownStopHostsWhen': ?rampDownStopHostsWhen,
      'rampDownWaitTimeMinutes': ?rampDownWaitTimeMinutes,
      'rampUpCapacityThresholdPct': ?rampUpCapacityThresholdPct,
      'rampUpLoadBalancingAlgorithm': ?rampUpLoadBalancingAlgorithm,
      'rampUpMinimumHostsPct': ?rampUpMinimumHostsPct,
      'rampUpStartTime':
          ?pulumi.Input.mapOptionalInputValue<Time, Map<String, dynamic>>(
            rampUpStartTime,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'scalingPlanName': scalingPlanName,
      'scalingPlanScheduleName': ?scalingPlanScheduleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfWeek: pulumi.decodeOptionalInput(
        map['daysOfWeek'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      offPeakLoadBalancingAlgorithm: pulumi.decodeOptionalInput(
        map['offPeakLoadBalancingAlgorithm'],
        (value) => value,
      ),
      offPeakStartTime: pulumi.decodeOptionalObjectInput(
        map['offPeakStartTime'],
        Time.fromMap,
      ),
      peakLoadBalancingAlgorithm: pulumi.decodeOptionalInput(
        map['peakLoadBalancingAlgorithm'],
        (value) => value,
      ),
      peakStartTime: pulumi.decodeOptionalObjectInput(
        map['peakStartTime'],
        Time.fromMap,
      ),
      rampDownCapacityThresholdPct: pulumi.decodeOptionalInput(
        map['rampDownCapacityThresholdPct'],
        pulumi.decodeInt,
      ),
      rampDownForceLogoffUsers: pulumi.decodeOptionalInput(
        map['rampDownForceLogoffUsers'],
        pulumi.decodeBool,
      ),
      rampDownLoadBalancingAlgorithm: pulumi.decodeOptionalInput(
        map['rampDownLoadBalancingAlgorithm'],
        (value) => value,
      ),
      rampDownMinimumHostsPct: pulumi.decodeOptionalInput(
        map['rampDownMinimumHostsPct'],
        pulumi.decodeInt,
      ),
      rampDownNotificationMessage: pulumi.decodeOptionalInput(
        map['rampDownNotificationMessage'],
        pulumi.decodeString,
      ),
      rampDownStartTime: pulumi.decodeOptionalObjectInput(
        map['rampDownStartTime'],
        Time.fromMap,
      ),
      rampDownStopHostsWhen: pulumi.decodeOptionalInput(
        map['rampDownStopHostsWhen'],
        (value) => value,
      ),
      rampDownWaitTimeMinutes: pulumi.decodeOptionalInput(
        map['rampDownWaitTimeMinutes'],
        pulumi.decodeInt,
      ),
      rampUpCapacityThresholdPct: pulumi.decodeOptionalInput(
        map['rampUpCapacityThresholdPct'],
        pulumi.decodeInt,
      ),
      rampUpLoadBalancingAlgorithm: pulumi.decodeOptionalInput(
        map['rampUpLoadBalancingAlgorithm'],
        (value) => value,
      ),
      rampUpMinimumHostsPct: pulumi.decodeOptionalInput(
        map['rampUpMinimumHostsPct'],
        pulumi.decodeInt,
      ),
      rampUpStartTime: pulumi.decodeOptionalObjectInput(
        map['rampUpStartTime'],
        Time.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scalingPlanName: pulumi.decodeInput(
        map['scalingPlanName'],
        pulumi.decodeString,
      ),
      scalingPlanScheduleName: pulumi.decodeOptionalInput(
        map['scalingPlanScheduleName'],
        pulumi.decodeString,
      ),
    );
  }
}
