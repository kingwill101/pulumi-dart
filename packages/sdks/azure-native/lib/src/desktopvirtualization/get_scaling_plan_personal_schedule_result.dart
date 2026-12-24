// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'time_response.dart';

/// Result data returned by getScalingPlanPersonalSchedule.
class GetScalingPlanPersonalScheduleResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// Set of days of the week on which this schedule is active.
  final List<String>? daysOfWeek;

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id;

  /// The name of the resource
  final String? name;

  /// Action to be taken after a user disconnect during the off-peak period.
  final String? offPeakActionOnDisconnect;

  /// Action to be taken after a logoff during the off-peak period.
  final String? offPeakActionOnLogoff;

  /// The time in minutes to wait before performing the desired session handling action when a user disconnects during the off-peak period.
  final int? offPeakMinutesToWaitOnDisconnect;

  /// The time in minutes to wait before performing the desired session handling action when a user logs off during the off-peak period.
  final int? offPeakMinutesToWaitOnLogoff;

  /// Starting time for off-peak period.
  final TimeResponse? offPeakStartTime;

  /// The desired configuration of Start VM On Connect for the hostpool during the off-peak phase.
  final String? offPeakStartVMOnConnect;

  /// Action to be taken after a user disconnect during the peak period.
  final String? peakActionOnDisconnect;

  /// Action to be taken after a logoff during the peak period.
  final String? peakActionOnLogoff;

  /// The time in minutes to wait before performing the desired session handling action when a user disconnects during the peak period.
  final int? peakMinutesToWaitOnDisconnect;

  /// The time in minutes to wait before performing the desired session handling action when a user logs off during the peak period.
  final int? peakMinutesToWaitOnLogoff;

  /// Starting time for peak period.
  final TimeResponse? peakStartTime;

  /// The desired configuration of Start VM On Connect for the hostpool during the peak phase.
  final String? peakStartVMOnConnect;

  /// Action to be taken after a user disconnect during the ramp down period.
  final String? rampDownActionOnDisconnect;

  /// Action to be taken after a logoff during the ramp down period.
  final String? rampDownActionOnLogoff;

  /// The time in minutes to wait before performing the desired session handling action when a user disconnects during the ramp down period.
  final int? rampDownMinutesToWaitOnDisconnect;

  /// The time in minutes to wait before performing the desired session handling action when a user logs off during the ramp down period.
  final int? rampDownMinutesToWaitOnLogoff;

  /// Starting time for ramp down period.
  final TimeResponse? rampDownStartTime;

  /// The desired configuration of Start VM On Connect for the hostpool during the ramp down phase.
  final String? rampDownStartVMOnConnect;

  /// Action to be taken after a user disconnect during the ramp up period.
  final String? rampUpActionOnDisconnect;

  /// Action to be taken after a logoff during the ramp up period.
  final String? rampUpActionOnLogoff;

  /// The desired startup behavior during the ramp up period for personal vms in the hostpool.
  final String? rampUpAutoStartHosts;

  /// The time in minutes to wait before performing the desired session handling action when a user disconnects during the ramp up period.
  final int? rampUpMinutesToWaitOnDisconnect;

  /// The time in minutes to wait before performing the desired session handling action when a user logs off during the ramp up period.
  final int? rampUpMinutesToWaitOnLogoff;

  /// Starting time for ramp up period.
  final TimeResponse? rampUpStartTime;

  /// The desired configuration of Start VM On Connect for the hostpool during the ramp up phase. If this is disabled, session hosts must be turned on using rampUpAutoStartHosts or by turning them on manually.
  final String? rampUpStartVMOnConnect;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetScalingPlanPersonalScheduleResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [daysOfWeek] Set of days of the week on which this schedule is active.
  /// [id] Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  /// [name] The name of the resource
  /// [offPeakActionOnDisconnect] Action to be taken after a user disconnect during the off-peak period.
  /// [offPeakActionOnLogoff] Action to be taken after a logoff during the off-peak period.
  /// [offPeakMinutesToWaitOnDisconnect] The time in minutes to wait before performing the desired session handling action when a user disconnects during the off-peak period.
  /// [offPeakMinutesToWaitOnLogoff] The time in minutes to wait before performing the desired session handling action when a user logs off during the off-peak period.
  /// [offPeakStartTime] Starting time for off-peak period.
  /// [offPeakStartVMOnConnect] The desired configuration of Start VM On Connect for the hostpool during the off-peak phase.
  /// [peakActionOnDisconnect] Action to be taken after a user disconnect during the peak period.
  /// [peakActionOnLogoff] Action to be taken after a logoff during the peak period.
  /// [peakMinutesToWaitOnDisconnect] The time in minutes to wait before performing the desired session handling action when a user disconnects during the peak period.
  /// [peakMinutesToWaitOnLogoff] The time in minutes to wait before performing the desired session handling action when a user logs off during the peak period.
  /// [peakStartTime] Starting time for peak period.
  /// [peakStartVMOnConnect] The desired configuration of Start VM On Connect for the hostpool during the peak phase.
  /// [rampDownActionOnDisconnect] Action to be taken after a user disconnect during the ramp down period.
  /// [rampDownActionOnLogoff] Action to be taken after a logoff during the ramp down period.
  /// [rampDownMinutesToWaitOnDisconnect] The time in minutes to wait before performing the desired session handling action when a user disconnects during the ramp down period.
  /// [rampDownMinutesToWaitOnLogoff] The time in minutes to wait before performing the desired session handling action when a user logs off during the ramp down period.
  /// [rampDownStartTime] Starting time for ramp down period.
  /// [rampDownStartVMOnConnect] The desired configuration of Start VM On Connect for the hostpool during the ramp down phase.
  /// [rampUpActionOnDisconnect] Action to be taken after a user disconnect during the ramp up period.
  /// [rampUpActionOnLogoff] Action to be taken after a logoff during the ramp up period.
  /// [rampUpAutoStartHosts] The desired startup behavior during the ramp up period for personal vms in the hostpool.
  /// [rampUpMinutesToWaitOnDisconnect] The time in minutes to wait before performing the desired session handling action when a user disconnects during the ramp up period.
  /// [rampUpMinutesToWaitOnLogoff] The time in minutes to wait before performing the desired session handling action when a user logs off during the ramp up period.
  /// [rampUpStartTime] Starting time for ramp up period.
  /// [rampUpStartVMOnConnect] The desired configuration of Start VM On Connect for the hostpool during the ramp up phase. If this is disabled, session hosts must be turned on using rampUpAutoStartHosts or by turning them on manually.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.azureApiVersion,
    this.daysOfWeek,
    this.id,
    this.name,
    this.offPeakActionOnDisconnect,
    this.offPeakActionOnLogoff,
    this.offPeakMinutesToWaitOnDisconnect,
    this.offPeakMinutesToWaitOnLogoff,
    this.offPeakStartTime,
    String? offPeakStartVMOnConnect,
    this.peakActionOnDisconnect,
    this.peakActionOnLogoff,
    this.peakMinutesToWaitOnDisconnect,
    this.peakMinutesToWaitOnLogoff,
    this.peakStartTime,
    String? peakStartVMOnConnect,
    this.rampDownActionOnDisconnect,
    this.rampDownActionOnLogoff,
    this.rampDownMinutesToWaitOnDisconnect,
    this.rampDownMinutesToWaitOnLogoff,
    this.rampDownStartTime,
    String? rampDownStartVMOnConnect,
    this.rampUpActionOnDisconnect,
    this.rampUpActionOnLogoff,
    this.rampUpAutoStartHosts,
    this.rampUpMinutesToWaitOnDisconnect,
    this.rampUpMinutesToWaitOnLogoff,
    this.rampUpStartTime,
    String? rampUpStartVMOnConnect,
    this.systemData,
    this.type,
  }) : offPeakStartVMOnConnect = offPeakStartVMOnConnect ?? 'Enable',
       peakStartVMOnConnect = peakStartVMOnConnect ?? 'Enable',
       rampDownStartVMOnConnect = rampDownStartVMOnConnect ?? 'Enable',
       rampUpStartVMOnConnect = rampUpStartVMOnConnect ?? 'Enable';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'daysOfWeek': ?daysOfWeek,
      'id': ?id,
      'name': ?name,
      'offPeakActionOnDisconnect': ?offPeakActionOnDisconnect,
      'offPeakActionOnLogoff': ?offPeakActionOnLogoff,
      'offPeakMinutesToWaitOnDisconnect': ?offPeakMinutesToWaitOnDisconnect,
      'offPeakMinutesToWaitOnLogoff': ?offPeakMinutesToWaitOnLogoff,
      'offPeakStartTime': ?offPeakStartTime?.toMap(),
      'offPeakStartVMOnConnect': ?offPeakStartVMOnConnect,
      'peakActionOnDisconnect': ?peakActionOnDisconnect,
      'peakActionOnLogoff': ?peakActionOnLogoff,
      'peakMinutesToWaitOnDisconnect': ?peakMinutesToWaitOnDisconnect,
      'peakMinutesToWaitOnLogoff': ?peakMinutesToWaitOnLogoff,
      'peakStartTime': ?peakStartTime?.toMap(),
      'peakStartVMOnConnect': ?peakStartVMOnConnect,
      'rampDownActionOnDisconnect': ?rampDownActionOnDisconnect,
      'rampDownActionOnLogoff': ?rampDownActionOnLogoff,
      'rampDownMinutesToWaitOnDisconnect': ?rampDownMinutesToWaitOnDisconnect,
      'rampDownMinutesToWaitOnLogoff': ?rampDownMinutesToWaitOnLogoff,
      'rampDownStartTime': ?rampDownStartTime?.toMap(),
      'rampDownStartVMOnConnect': ?rampDownStartVMOnConnect,
      'rampUpActionOnDisconnect': ?rampUpActionOnDisconnect,
      'rampUpActionOnLogoff': ?rampUpActionOnLogoff,
      'rampUpAutoStartHosts': ?rampUpAutoStartHosts,
      'rampUpMinutesToWaitOnDisconnect': ?rampUpMinutesToWaitOnDisconnect,
      'rampUpMinutesToWaitOnLogoff': ?rampUpMinutesToWaitOnLogoff,
      'rampUpStartTime': ?rampUpStartTime?.toMap(),
      'rampUpStartVMOnConnect': ?rampUpStartVMOnConnect,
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
      offPeakActionOnDisconnect: pulumi.decodeOptional(
        map['offPeakActionOnDisconnect'],
        pulumi.decodeString,
      ),
      offPeakActionOnLogoff: pulumi.decodeOptional(
        map['offPeakActionOnLogoff'],
        pulumi.decodeString,
      ),
      offPeakMinutesToWaitOnDisconnect: pulumi.decodeOptional(
        map['offPeakMinutesToWaitOnDisconnect'],
        pulumi.decodeInt,
      ),
      offPeakMinutesToWaitOnLogoff: pulumi.decodeOptional(
        map['offPeakMinutesToWaitOnLogoff'],
        pulumi.decodeInt,
      ),
      offPeakStartTime: pulumi.decodeNullableObject(
        map['offPeakStartTime'],
        TimeResponse.fromMap,
      ),
      offPeakStartVMOnConnect: pulumi.decodeOptional(
        map['offPeakStartVMOnConnect'],
        pulumi.decodeString,
      ),
      peakActionOnDisconnect: pulumi.decodeOptional(
        map['peakActionOnDisconnect'],
        pulumi.decodeString,
      ),
      peakActionOnLogoff: pulumi.decodeOptional(
        map['peakActionOnLogoff'],
        pulumi.decodeString,
      ),
      peakMinutesToWaitOnDisconnect: pulumi.decodeOptional(
        map['peakMinutesToWaitOnDisconnect'],
        pulumi.decodeInt,
      ),
      peakMinutesToWaitOnLogoff: pulumi.decodeOptional(
        map['peakMinutesToWaitOnLogoff'],
        pulumi.decodeInt,
      ),
      peakStartTime: pulumi.decodeNullableObject(
        map['peakStartTime'],
        TimeResponse.fromMap,
      ),
      peakStartVMOnConnect: pulumi.decodeOptional(
        map['peakStartVMOnConnect'],
        pulumi.decodeString,
      ),
      rampDownActionOnDisconnect: pulumi.decodeOptional(
        map['rampDownActionOnDisconnect'],
        pulumi.decodeString,
      ),
      rampDownActionOnLogoff: pulumi.decodeOptional(
        map['rampDownActionOnLogoff'],
        pulumi.decodeString,
      ),
      rampDownMinutesToWaitOnDisconnect: pulumi.decodeOptional(
        map['rampDownMinutesToWaitOnDisconnect'],
        pulumi.decodeInt,
      ),
      rampDownMinutesToWaitOnLogoff: pulumi.decodeOptional(
        map['rampDownMinutesToWaitOnLogoff'],
        pulumi.decodeInt,
      ),
      rampDownStartTime: pulumi.decodeNullableObject(
        map['rampDownStartTime'],
        TimeResponse.fromMap,
      ),
      rampDownStartVMOnConnect: pulumi.decodeOptional(
        map['rampDownStartVMOnConnect'],
        pulumi.decodeString,
      ),
      rampUpActionOnDisconnect: pulumi.decodeOptional(
        map['rampUpActionOnDisconnect'],
        pulumi.decodeString,
      ),
      rampUpActionOnLogoff: pulumi.decodeOptional(
        map['rampUpActionOnLogoff'],
        pulumi.decodeString,
      ),
      rampUpAutoStartHosts: pulumi.decodeOptional(
        map['rampUpAutoStartHosts'],
        pulumi.decodeString,
      ),
      rampUpMinutesToWaitOnDisconnect: pulumi.decodeOptional(
        map['rampUpMinutesToWaitOnDisconnect'],
        pulumi.decodeInt,
      ),
      rampUpMinutesToWaitOnLogoff: pulumi.decodeOptional(
        map['rampUpMinutesToWaitOnLogoff'],
        pulumi.decodeInt,
      ),
      rampUpStartTime: pulumi.decodeNullableObject(
        map['rampUpStartTime'],
        TimeResponse.fromMap,
      ),
      rampUpStartVMOnConnect: pulumi.decodeOptional(
        map['rampUpStartVMOnConnect'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
