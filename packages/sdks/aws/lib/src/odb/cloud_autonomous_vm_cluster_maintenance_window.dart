// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_autonomous_vm_cluster_maintenance_window_days_of_week.dart';
import 'cloud_autonomous_vm_cluster_maintenance_window_month.dart';

class const CloudAutonomousVmClusterMaintenanceWindow({
  /// Days of the week when maintenance can be performed. Changing this will force terraform to create new resource. See `daysOfWeek` Block below.
  final pulumi.Input<
    List<CloudAutonomousVmClusterMaintenanceWindowDaysOfWeek>?
  >?
  daysOfWeeks,

  /// Hours of the day when maintenance can be performed. Changing this will force terraform to create new resource.
  final pulumi.Input<List<int>?>? hoursOfDays,

  /// Lead time in weeks before the maintenance window. Changing this will force terraform to create new resource.
  final pulumi.Input<int?>? leadTimeInWeeks,

  /// Months when maintenance can be performed. Changing this will force terraform to create new resource. See `months` Block below.
  final pulumi.Input<List<CloudAutonomousVmClusterMaintenanceWindowMonth>?>?
  months,

  /// Preference for the maintenance window scheduling. Changing this will force terraform to create new resource.
  required final pulumi.Input<String> preference,

  /// Whether to skip release updates during maintenance. Changing this will force terraform to create new resource.
  final pulumi.Input<List<int>?>? weeksOfMonths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysOfWeeks':
          ?pulumi.Input.mapOptionalInputValue<
            List<CloudAutonomousVmClusterMaintenanceWindowDaysOfWeek>,
            List<Map<String, dynamic>>
          >(
            daysOfWeeks,
            (value) =>
                pulumi.Input.encodeList<
                  CloudAutonomousVmClusterMaintenanceWindowDaysOfWeek,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hoursOfDays': ?hoursOfDays,
      'leadTimeInWeeks': ?leadTimeInWeeks,
      'months':
          ?pulumi.Input.mapOptionalInputValue<
            List<CloudAutonomousVmClusterMaintenanceWindowMonth>,
            List<Map<String, dynamic>>
          >(
            months,
            (value) =>
                pulumi.Input.encodeList<
                  CloudAutonomousVmClusterMaintenanceWindowMonth,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'preference': preference,
      'weeksOfMonths': ?weeksOfMonths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysOfWeeks: pulumi.decodeOptionalInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeObjectList(
          value,
          CloudAutonomousVmClusterMaintenanceWindowDaysOfWeek.fromMap,
        ),
      ),
      hoursOfDays: pulumi.decodeOptionalInput(
        map['hoursOfDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      leadTimeInWeeks: pulumi.decodeOptionalInput(
        map['leadTimeInWeeks'],
        pulumi.decodeInt,
      ),
      months: pulumi.decodeOptionalInput(
        map['months'],
        (value) => pulumi.decodeObjectList(
          value,
          CloudAutonomousVmClusterMaintenanceWindowMonth.fromMap,
        ),
      ),
      preference: pulumi.decodeInput(map['preference'], pulumi.decodeString),
      weeksOfMonths: pulumi.decodeOptionalInput(
        map['weeksOfMonths'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
