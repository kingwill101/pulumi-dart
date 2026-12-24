// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'time_response.dart';

/// A ScalingPlanPooledSchedule.
class const ScalingScheduleResponse({
  /// Set of days of the week on which this schedule is active.
  final pulumi.Input<List<String>?>? daysOfWeek,

  /// Name of the ScalingPlanPooledSchedule.
  final pulumi.Input<String?>? name,

  /// Load balancing algorithm for off-peak period.
  final pulumi.Input<String?>? offPeakLoadBalancingAlgorithm,

  /// Starting time for off-peak period.
  final pulumi.Input<TimeResponse?>? offPeakStartTime,

  /// Load balancing algorithm for peak period.
  final pulumi.Input<String?>? peakLoadBalancingAlgorithm,

  /// Starting time for peak period.
  final pulumi.Input<TimeResponse?>? peakStartTime,

  /// Capacity threshold for ramp down period.
  final pulumi.Input<int?>? rampDownCapacityThresholdPct,

  /// Should users be logged off forcefully from hosts.
  final pulumi.Input<bool?>? rampDownForceLogoffUsers,

  /// Load balancing algorithm for ramp down period.
  final pulumi.Input<String?>? rampDownLoadBalancingAlgorithm,

  /// Minimum host percentage for ramp down period.
  final pulumi.Input<int?>? rampDownMinimumHostsPct,

  /// Notification message for users during ramp down period.
  final pulumi.Input<String?>? rampDownNotificationMessage,

  /// Starting time for ramp down period.
  final pulumi.Input<TimeResponse?>? rampDownStartTime,

  /// Specifies when to stop hosts during ramp down period.
  final pulumi.Input<String?>? rampDownStopHostsWhen,

  /// Number of minutes to wait to stop hosts during ramp down period.
  final pulumi.Input<int?>? rampDownWaitTimeMinutes,

  /// Capacity threshold for ramp up period.
  final pulumi.Input<int?>? rampUpCapacityThresholdPct,

  /// Load balancing algorithm for ramp up period.
  final pulumi.Input<String?>? rampUpLoadBalancingAlgorithm,

  /// Minimum host percentage for ramp up period.
  final pulumi.Input<int?>? rampUpMinimumHostsPct,

  /// Starting time for ramp up period.
  final pulumi.Input<TimeResponse?>? rampUpStartTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfWeek': ?daysOfWeek,
      'name': ?name,
      'offPeakLoadBalancingAlgorithm': ?offPeakLoadBalancingAlgorithm,
      'offPeakStartTime':
          ?pulumi.Input.mapOptionalInputValue<
            TimeResponse,
            Map<String, dynamic>
          >(offPeakStartTime, (value) => value.toMap()),
      'peakLoadBalancingAlgorithm': ?peakLoadBalancingAlgorithm,
      'peakStartTime':
          ?pulumi.Input.mapOptionalInputValue<
            TimeResponse,
            Map<String, dynamic>
          >(peakStartTime, (value) => value.toMap()),
      'rampDownCapacityThresholdPct': ?rampDownCapacityThresholdPct,
      'rampDownForceLogoffUsers': ?rampDownForceLogoffUsers,
      'rampDownLoadBalancingAlgorithm': ?rampDownLoadBalancingAlgorithm,
      'rampDownMinimumHostsPct': ?rampDownMinimumHostsPct,
      'rampDownNotificationMessage': ?rampDownNotificationMessage,
      'rampDownStartTime':
          ?pulumi.Input.mapOptionalInputValue<
            TimeResponse,
            Map<String, dynamic>
          >(rampDownStartTime, (value) => value.toMap()),
      'rampDownStopHostsWhen': ?rampDownStopHostsWhen,
      'rampDownWaitTimeMinutes': ?rampDownWaitTimeMinutes,
      'rampUpCapacityThresholdPct': ?rampUpCapacityThresholdPct,
      'rampUpLoadBalancingAlgorithm': ?rampUpLoadBalancingAlgorithm,
      'rampUpMinimumHostsPct': ?rampUpMinimumHostsPct,
      'rampUpStartTime':
          ?pulumi.Input.mapOptionalInputValue<
            TimeResponse,
            Map<String, dynamic>
          >(rampUpStartTime, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfWeek: pulumi.decodeOptionalInput(
        map['daysOfWeek'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      offPeakLoadBalancingAlgorithm: pulumi.decodeOptionalInput(
        map['offPeakLoadBalancingAlgorithm'],
        pulumi.decodeString,
      ),
      offPeakStartTime: pulumi.decodeOptionalObjectInput(
        map['offPeakStartTime'],
        TimeResponse.fromMap,
      ),
      peakLoadBalancingAlgorithm: pulumi.decodeOptionalInput(
        map['peakLoadBalancingAlgorithm'],
        pulumi.decodeString,
      ),
      peakStartTime: pulumi.decodeOptionalObjectInput(
        map['peakStartTime'],
        TimeResponse.fromMap,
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
        pulumi.decodeString,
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
        TimeResponse.fromMap,
      ),
      rampDownStopHostsWhen: pulumi.decodeOptionalInput(
        map['rampDownStopHostsWhen'],
        pulumi.decodeString,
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
        pulumi.decodeString,
      ),
      rampUpMinimumHostsPct: pulumi.decodeOptionalInput(
        map['rampUpMinimumHostsPct'],
        pulumi.decodeInt,
      ),
      rampUpStartTime: pulumi.decodeOptionalObjectInput(
        map['rampUpStartTime'],
        TimeResponse.fromMap,
      ),
    );
  }
}
