// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_autonomous_vm_cluster_maintenance_window_days_of_week.dart';
import 'get_cloud_autonomous_vm_cluster_maintenance_window_month.dart';

class const GetCloudAutonomousVmClusterMaintenanceWindow({
  /// Days of the week when maintenance can be performed. See `daysOfWeek` Block below.
  required final pulumi.Input<
    List<GetCloudAutonomousVmClusterMaintenanceWindowDaysOfWeek>
  >
  daysOfWeeks,

  /// Hours of the day when maintenance can be performed.
  required final pulumi.Input<List<int>> hoursOfDays,

  /// Lead time in weeks before the maintenance window.
  required final pulumi.Input<int> leadTimeInWeeks,

  /// Months when maintenance can be performed. See `months` Block below.
  required final pulumi.Input<
    List<GetCloudAutonomousVmClusterMaintenanceWindowMonth>
  >
  months,

  /// Preference for the maintenance window scheduling.
  required final pulumi.Input<String> preference,

  /// Weeks of the month when maintenance can be performed.
  required final pulumi.Input<List<int>> weeksOfMonths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfWeeks':
          pulumi.Input.mapInputValue<
            List<GetCloudAutonomousVmClusterMaintenanceWindowDaysOfWeek>,
            List<Map<String, dynamic>>
          >(
            daysOfWeeks,
            (value) =>
                pulumi.Input.encodeList<
                  GetCloudAutonomousVmClusterMaintenanceWindowDaysOfWeek,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hoursOfDays': hoursOfDays,
      'leadTimeInWeeks': leadTimeInWeeks,
      'months':
          pulumi.Input.mapInputValue<
            List<GetCloudAutonomousVmClusterMaintenanceWindowMonth>,
            List<Map<String, dynamic>>
          >(
            months,
            (value) =>
                pulumi.Input.encodeList<
                  GetCloudAutonomousVmClusterMaintenanceWindowMonth,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'preference': preference,
      'weeksOfMonths': weeksOfMonths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfWeeks: pulumi.decodeInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudAutonomousVmClusterMaintenanceWindowDaysOfWeek.fromMap,
        ),
      ),
      hoursOfDays: pulumi.decodeInput(
        map['hoursOfDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      leadTimeInWeeks: pulumi.decodeInput(
        map['leadTimeInWeeks'],
        pulumi.decodeInt,
      ),
      months: pulumi.decodeInput(
        map['months'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudAutonomousVmClusterMaintenanceWindowMonth.fromMap,
        ),
      ),
      preference: pulumi.decodeInput(map['preference'], pulumi.decodeString),
      weeksOfMonths: pulumi.decodeInput(
        map['weeksOfMonths'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
