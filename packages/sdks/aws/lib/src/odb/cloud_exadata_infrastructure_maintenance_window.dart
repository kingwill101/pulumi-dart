// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_exadata_infrastructure_maintenance_window_days_of_week.dart';
import 'cloud_exadata_infrastructure_maintenance_window_month.dart';

class const CloudExadataInfrastructureMaintenanceWindow({
  /// Custom action timeout in minutes for the maintenance window.
  required final pulumi.Input<int> customActionTimeoutInMins,

  /// Days of the week when maintenance can be performed. See `daysOfWeek` Block below.
  final pulumi.Input<
    List<CloudExadataInfrastructureMaintenanceWindowDaysOfWeek>?
  >?
  daysOfWeeks,

  /// Hours of the day when maintenance can be performed.
  final pulumi.Input<List<int>?>? hoursOfDays,

  /// Whether custom action timeout is enabled for the maintenance window.
  required final pulumi.Input<bool> isCustomActionTimeoutEnabled,

  /// Lead time in weeks before the maintenance window.
  final pulumi.Input<int?>? leadTimeInWeeks,

  /// Months when maintenance can be performed. See `months` Block below.
  final pulumi.Input<List<CloudExadataInfrastructureMaintenanceWindowMonth>?>?
  months,

  /// Patching mode for the maintenance window.
  required final pulumi.Input<String> patchingMode,

  /// Preference for the maintenance window scheduling.
  required final pulumi.Input<String> preference,

  /// Weeks of the month when maintenance can be performed.
  final pulumi.Input<List<int>?>? weeksOfMonths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customActionTimeoutInMins': customActionTimeoutInMins,
      'daysOfWeeks':
          ?pulumi.Input.mapOptionalInputValue<
            List<CloudExadataInfrastructureMaintenanceWindowDaysOfWeek>,
            List<Map<String, dynamic>>
          >(
            daysOfWeeks,
            (value) =>
                pulumi.Input.encodeList<
                  CloudExadataInfrastructureMaintenanceWindowDaysOfWeek,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hoursOfDays': ?hoursOfDays,
      'isCustomActionTimeoutEnabled': isCustomActionTimeoutEnabled,
      'leadTimeInWeeks': ?leadTimeInWeeks,
      'months':
          ?pulumi.Input.mapOptionalInputValue<
            List<CloudExadataInfrastructureMaintenanceWindowMonth>,
            List<Map<String, dynamic>>
          >(
            months,
            (value) =>
                pulumi.Input.encodeList<
                  CloudExadataInfrastructureMaintenanceWindowMonth,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'patchingMode': patchingMode,
      'preference': preference,
      'weeksOfMonths': ?weeksOfMonths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customActionTimeoutInMins: pulumi.decodeInput(
        map['customActionTimeoutInMins'],
        pulumi.decodeInt,
      ),
      daysOfWeeks: pulumi.decodeOptionalInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeObjectList(
          value,
          CloudExadataInfrastructureMaintenanceWindowDaysOfWeek.fromMap,
        ),
      ),
      hoursOfDays: pulumi.decodeOptionalInput(
        map['hoursOfDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      isCustomActionTimeoutEnabled: pulumi.decodeInput(
        map['isCustomActionTimeoutEnabled'],
        pulumi.decodeBool,
      ),
      leadTimeInWeeks: pulumi.decodeOptionalInput(
        map['leadTimeInWeeks'],
        pulumi.decodeInt,
      ),
      months: pulumi.decodeOptionalInput(
        map['months'],
        (value) => pulumi.decodeObjectList(
          value,
          CloudExadataInfrastructureMaintenanceWindowMonth.fromMap,
        ),
      ),
      patchingMode: pulumi.decodeInput(
        map['patchingMode'],
        pulumi.decodeString,
      ),
      preference: pulumi.decodeInput(map['preference'], pulumi.decodeString),
      weeksOfMonths: pulumi.decodeOptionalInput(
        map['weeksOfMonths'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
