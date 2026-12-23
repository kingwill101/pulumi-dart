// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_cloud_autonomous_vm_cluster_maintenance_window_days_of_week.dart';
import 'get_cloud_autonomous_vm_cluster_maintenance_window_month.dart';

class GetCloudAutonomousVmClusterMaintenanceWindow {
  /// Days of the week when maintenance can be performed. See `daysOfWeek` Block below.
  final pulumi.Input<List<GetCloudAutonomousVmClusterMaintenanceWindowDaysOfWeek>> daysOfWeeks;
  /// Hours of the day when maintenance can be performed.
  final pulumi.Input<List<int>> hoursOfDays;
  /// Lead time in weeks before the maintenance window.
  final pulumi.Input<int> leadTimeInWeeks;
  /// Months when maintenance can be performed. See `months` Block below.
  final pulumi.Input<List<GetCloudAutonomousVmClusterMaintenanceWindowMonth>> months;
  /// Preference for the maintenance window scheduling.
  final pulumi.Input<String> preference;
  /// Weeks of the month when maintenance can be performed.
  final pulumi.Input<List<int>> weeksOfMonths;

  /// Creates a new [GetCloudAutonomousVmClusterMaintenanceWindow].
  /// [daysOfWeeks] Days of the week when maintenance can be performed. See `daysOfWeek` Block below.
  /// [hoursOfDays] Hours of the day when maintenance can be performed.
  /// [leadTimeInWeeks] Lead time in weeks before the maintenance window.
  /// [months] Months when maintenance can be performed. See `months` Block below.
  /// [preference] Preference for the maintenance window scheduling.
  /// [weeksOfMonths] Weeks of the month when maintenance can be performed.
  const GetCloudAutonomousVmClusterMaintenanceWindow({
    required this.daysOfWeeks,
    required this.hoursOfDays,
    required this.leadTimeInWeeks,
    required this.months,
    required this.preference,
    required this.weeksOfMonths,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfWeeks': pulumi.Input.mapInputValue<List<GetCloudAutonomousVmClusterMaintenanceWindowDaysOfWeek>, List<Map<String, dynamic>>>(daysOfWeeks, (value) => pulumi.Input.encodeList<GetCloudAutonomousVmClusterMaintenanceWindowDaysOfWeek, Map<String, dynamic>>(value, (value) => value.toMap())),
      'hoursOfDays': hoursOfDays,
      'leadTimeInWeeks': leadTimeInWeeks,
      'months': pulumi.Input.mapInputValue<List<GetCloudAutonomousVmClusterMaintenanceWindowMonth>, List<Map<String, dynamic>>>(months, (value) => pulumi.Input.encodeList<GetCloudAutonomousVmClusterMaintenanceWindowMonth, Map<String, dynamic>>(value, (value) => value.toMap())),
      'preference': preference,
      'weeksOfMonths': weeksOfMonths,
    };
  }

  factory GetCloudAutonomousVmClusterMaintenanceWindow.fromMap(Map<String, dynamic> map) {
    return GetCloudAutonomousVmClusterMaintenanceWindow(
      daysOfWeeks: pulumi.Input.fromValue(pulumi.Input.decodeList<GetCloudAutonomousVmClusterMaintenanceWindowDaysOfWeek>(map['daysOfWeeks']!, (value) => GetCloudAutonomousVmClusterMaintenanceWindowDaysOfWeek.fromMap((value as Map).cast<String, dynamic>()))),
      hoursOfDays: pulumi.Input.fromValue((map['hoursOfDays'] as List).cast<int>()),
      leadTimeInWeeks: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['leadTimeInWeeks'])),
      months: pulumi.Input.fromValue(pulumi.Input.decodeList<GetCloudAutonomousVmClusterMaintenanceWindowMonth>(map['months']!, (value) => GetCloudAutonomousVmClusterMaintenanceWindowMonth.fromMap((value as Map).cast<String, dynamic>()))),
      preference: pulumi.Input.fromValue(map['preference'] as String),
      weeksOfMonths: pulumi.Input.fromValue((map['weeksOfMonths'] as List).cast<int>()),
    );
  }
}
