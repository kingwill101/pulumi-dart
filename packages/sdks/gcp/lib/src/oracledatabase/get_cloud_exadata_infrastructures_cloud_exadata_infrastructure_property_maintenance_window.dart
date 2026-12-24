// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCloudExadataInfrastructuresCloudExadataInfrastructurePropertyMaintenanceWindow({
  /// Determines the amount of time the system will wait before the start of each
  /// database server patching operation. Custom action timeout is in minutes and
  /// valid value is between 15 to 120 (inclusive).
  required final pulumi.Input<int> customActionTimeoutMins,

  /// Days during the week when maintenance should be performed.
  required final pulumi.Input<List<String>> daysOfWeeks,

  /// The window of hours during the day when maintenance should be performed.
  /// The window is a 4 hour slot. Valid values are:
  /// 0 - represents time slot 0:00 - 3:59 UTC
  /// 4 - represents time slot 4:00 - 7:59 UTC
  /// 8 - represents time slot 8:00 - 11:59 UTC
  /// 12 - represents time slot 12:00 - 15:59 UTC
  /// 16 - represents time slot 16:00 - 19:59 UTC
  /// 20 - represents time slot 20:00 - 23:59 UTC
  required final pulumi.Input<List<int>> hoursOfDays,

  /// If true, enables the configuration of a custom action timeout (waiting
  /// period) between database server patching operations.
  required final pulumi.Input<bool> isCustomActionTimeoutEnabled,

  /// Lead time window allows user to set a lead time to prepare for a down time.
  /// The lead time is in weeks and valid value is between 1 to 4.
  required final pulumi.Input<int> leadTimeWeek,

  /// Months during the year when maintenance should be performed.
  required final pulumi.Input<List<String>> months,

  /// Cloud CloudExadataInfrastructure node patching method, either "ROLLING"
  /// or "NONROLLING". Default value is ROLLING.
  /// Possible values:
  /// PATCHING_MODE_UNSPECIFIED
  /// ROLLING
  /// NON_ROLLING
  required final pulumi.Input<String> patchingMode,

  /// The maintenance window scheduling preference.
  /// Possible values:
  /// MAINTENANCE_WINDOW_PREFERENCE_UNSPECIFIED
  /// CUSTOM_PREFERENCE
  /// NO_PREFERENCE
  required final pulumi.Input<String> preference,

  /// Weeks during the month when maintenance should be performed. Weeks start on
  /// the 1st, 8th, 15th, and 22nd days of the month, and have a duration of 7
  /// days. Weeks start and end based on calendar dates, not days of the week.
  required final pulumi.Input<List<int>> weeksOfMonths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customActionTimeoutMins': customActionTimeoutMins,
      'daysOfWeeks': daysOfWeeks,
      'hoursOfDays': hoursOfDays,
      'isCustomActionTimeoutEnabled': isCustomActionTimeoutEnabled,
      'leadTimeWeek': leadTimeWeek,
      'months': months,
      'patchingMode': patchingMode,
      'preference': preference,
      'weeksOfMonths': weeksOfMonths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customActionTimeoutMins: pulumi.decodeInput(
        map['customActionTimeoutMins'],
        pulumi.decodeInt,
      ),
      daysOfWeeks: pulumi.decodeInput(
        map['daysOfWeeks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      hoursOfDays: pulumi.decodeInput(
        map['hoursOfDays'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      isCustomActionTimeoutEnabled: pulumi.decodeInput(
        map['isCustomActionTimeoutEnabled'],
        pulumi.decodeBool,
      ),
      leadTimeWeek: pulumi.decodeInput(map['leadTimeWeek'], pulumi.decodeInt),
      months: pulumi.decodeInput(
        map['months'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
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
