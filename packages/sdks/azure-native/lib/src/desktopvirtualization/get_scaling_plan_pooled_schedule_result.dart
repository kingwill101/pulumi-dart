// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'time_response.dart';

/// Result data returned by getScalingPlanPooledSchedule.
class const GetScalingPlanPooledScheduleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Set of days of the week on which this schedule is active.
  final List<String>? daysOfWeek,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Load balancing algorithm for off-peak period.
  final String? offPeakLoadBalancingAlgorithm,

  /// Starting time for off-peak period.
  final TimeResponse? offPeakStartTime,

  /// Load balancing algorithm for peak period.
  final String? peakLoadBalancingAlgorithm,

  /// Starting time for peak period.
  final TimeResponse? peakStartTime,

  /// Capacity threshold for ramp down period.
  final int? rampDownCapacityThresholdPct,

  /// Should users be logged off forcefully from hosts.
  final bool? rampDownForceLogoffUsers,

  /// Load balancing algorithm for ramp down period.
  final String? rampDownLoadBalancingAlgorithm,

  /// Minimum host percentage for ramp down period.
  final int? rampDownMinimumHostsPct,

  /// Notification message for users during ramp down period.
  final String? rampDownNotificationMessage,

  /// Starting time for ramp down period.
  final TimeResponse? rampDownStartTime,

  /// Specifies when to stop hosts during ramp down period.
  final String? rampDownStopHostsWhen,

  /// Number of minutes to wait to stop hosts during ramp down period.
  final int? rampDownWaitTimeMinutes,

  /// Capacity threshold for ramp up period.
  final int? rampUpCapacityThresholdPct,

  /// Load balancing algorithm for ramp up period.
  final String? rampUpLoadBalancingAlgorithm,

  /// Minimum host percentage for ramp up period.
  final int? rampUpMinimumHostsPct,

  /// Starting time for ramp up period.
  final TimeResponse? rampUpStartTime,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'daysOfWeek': ?daysOfWeek,
      'id': ?id,
      'name': ?name,
      'offPeakLoadBalancingAlgorithm': ?offPeakLoadBalancingAlgorithm,
      'offPeakStartTime': ?offPeakStartTime?.toMap(),
      'peakLoadBalancingAlgorithm': ?peakLoadBalancingAlgorithm,
      'peakStartTime': ?peakStartTime?.toMap(),
      'rampDownCapacityThresholdPct': ?rampDownCapacityThresholdPct,
      'rampDownForceLogoffUsers': ?rampDownForceLogoffUsers,
      'rampDownLoadBalancingAlgorithm': ?rampDownLoadBalancingAlgorithm,
      'rampDownMinimumHostsPct': ?rampDownMinimumHostsPct,
      'rampDownNotificationMessage': ?rampDownNotificationMessage,
      'rampDownStartTime': ?rampDownStartTime?.toMap(),
      'rampDownStopHostsWhen': ?rampDownStopHostsWhen,
      'rampDownWaitTimeMinutes': ?rampDownWaitTimeMinutes,
      'rampUpCapacityThresholdPct': ?rampUpCapacityThresholdPct,
      'rampUpLoadBalancingAlgorithm': ?rampUpLoadBalancingAlgorithm,
      'rampUpMinimumHostsPct': ?rampUpMinimumHostsPct,
      'rampUpStartTime': ?rampUpStartTime?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      daysOfWeek: pulumi.decodeOptional(
        map['daysOfWeek'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      offPeakLoadBalancingAlgorithm: pulumi.decodeOptional(
        map['offPeakLoadBalancingAlgorithm'],
        pulumi.decodeString,
      ),
      offPeakStartTime: pulumi.decodeNullableObject(
        map['offPeakStartTime'],
        TimeResponse.fromMap,
      ),
      peakLoadBalancingAlgorithm: pulumi.decodeOptional(
        map['peakLoadBalancingAlgorithm'],
        pulumi.decodeString,
      ),
      peakStartTime: pulumi.decodeNullableObject(
        map['peakStartTime'],
        TimeResponse.fromMap,
      ),
      rampDownCapacityThresholdPct: pulumi.decodeOptional(
        map['rampDownCapacityThresholdPct'],
        pulumi.decodeInt,
      ),
      rampDownForceLogoffUsers: pulumi.decodeOptional(
        map['rampDownForceLogoffUsers'],
        pulumi.decodeBool,
      ),
      rampDownLoadBalancingAlgorithm: pulumi.decodeOptional(
        map['rampDownLoadBalancingAlgorithm'],
        pulumi.decodeString,
      ),
      rampDownMinimumHostsPct: pulumi.decodeOptional(
        map['rampDownMinimumHostsPct'],
        pulumi.decodeInt,
      ),
      rampDownNotificationMessage: pulumi.decodeOptional(
        map['rampDownNotificationMessage'],
        pulumi.decodeString,
      ),
      rampDownStartTime: pulumi.decodeNullableObject(
        map['rampDownStartTime'],
        TimeResponse.fromMap,
      ),
      rampDownStopHostsWhen: pulumi.decodeOptional(
        map['rampDownStopHostsWhen'],
        pulumi.decodeString,
      ),
      rampDownWaitTimeMinutes: pulumi.decodeOptional(
        map['rampDownWaitTimeMinutes'],
        pulumi.decodeInt,
      ),
      rampUpCapacityThresholdPct: pulumi.decodeOptional(
        map['rampUpCapacityThresholdPct'],
        pulumi.decodeInt,
      ),
      rampUpLoadBalancingAlgorithm: pulumi.decodeOptional(
        map['rampUpLoadBalancingAlgorithm'],
        pulumi.decodeString,
      ),
      rampUpMinimumHostsPct: pulumi.decodeOptional(
        map['rampUpMinimumHostsPct'],
        pulumi.decodeInt,
      ),
      rampUpStartTime: pulumi.decodeNullableObject(
        map['rampUpStartTime'],
        TimeResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
