// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cloud_exadata_infrastructure_maintenance_window_days_of_week.dart';
import 'get_cloud_exadata_infrastructure_maintenance_window_month.dart';

class const GetCloudExadataInfrastructureMaintenanceWindow({
  /// Custom action timeout in minutes for the maintenance window.
  required final pulumi.Input<int> customActionTimeoutInMins,

  /// Days of the week when maintenance can be performed. See `daysOfWeek` Block below.
  required final pulumi.Input<
    List<GetCloudExadataInfrastructureMaintenanceWindowDaysOfWeek>
  >
  daysOfWeeks,

  /// Hours of the day when maintenance can be performed.
  required final pulumi.Input<List<int>> hoursOfDays,

  /// Whether custom action timeout is enabled for the maintenance window.
  required final pulumi.Input<bool> isCustomActionTimeoutEnabled,

  /// Lead time in weeks before the maintenance window.
  required final pulumi.Input<int> leadTimeInWeeks,

  /// Months when maintenance can be performed. See `months` Block below.
  required final pulumi.Input<
    List<GetCloudExadataInfrastructureMaintenanceWindowMonth>
  >
  months,

  /// Patching mode for the maintenance window.
  required final pulumi.Input<String> patchingMode,

  /// Preference for the maintenance window scheduling.
  required final pulumi.Input<String> preference,

  /// Weeks of the month when maintenance can be performed.
  required final pulumi.Input<List<int>> weeksOfMonths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customActionTimeoutInMins': customActionTimeoutInMins,
      'daysOfWeeks':
          pulumi.Input.mapInputValue<
            List<GetCloudExadataInfrastructureMaintenanceWindowDaysOfWeek>,
            List<Map<String, dynamic>>
          >(
            daysOfWeeks,
            (value) =>
                pulumi.Input.encodeList<
                  GetCloudExadataInfrastructureMaintenanceWindowDaysOfWeek,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hoursOfDays': hoursOfDays,
      'isCustomActionTimeoutEnabled': isCustomActionTimeoutEnabled,
      'leadTimeInWeeks': leadTimeInWeeks,
      'months':
          pulumi.Input.mapInputValue<
            List<GetCloudExadataInfrastructureMaintenanceWindowMonth>,
            List<Map<String, dynamic>>
          >(
            months,
            (value) =>
                pulumi.Input.encodeList<
                  GetCloudExadataInfrastructureMaintenanceWindowMonth,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'patchingMode': patchingMode,
      'preference': preference,
      'weeksOfMonths': weeksOfMonths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customActionTimeoutInMins: pulumi.decodeInput(
        map['customActionTimeoutInMins'],
        pulumi.decodeInt,
      ),
      daysOfWeeks: pulumi.decodeInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudExadataInfrastructureMaintenanceWindowDaysOfWeek.fromMap,
        ),
      ),
      hoursOfDays: pulumi.decodeInput(
        map['hoursOfDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      isCustomActionTimeoutEnabled: pulumi.decodeInput(
        map['isCustomActionTimeoutEnabled'],
        pulumi.decodeBool,
      ),
      leadTimeInWeeks: pulumi.decodeInput(
        map['leadTimeInWeeks'],
        pulumi.decodeInt,
      ),
      months: pulumi.decodeInput(
        map['months'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCloudExadataInfrastructureMaintenanceWindowMonth.fromMap,
        ),
      ),
      patchingMode: pulumi.decodeInput(
        map['patchingMode'],
        pulumi.decodeString,
      ),
      preference: pulumi.decodeInput(map['preference'], pulumi.decodeString),
      weeksOfMonths: pulumi.decodeInput(
        map['weeksOfMonths'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
