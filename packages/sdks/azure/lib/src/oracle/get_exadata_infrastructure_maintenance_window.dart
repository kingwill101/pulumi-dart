// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetExadataInfrastructureMaintenanceWindow({
  /// If true, enables the configuration of a custom action timeout (waiting period) between database servers patching operations.
  required final pulumi.Input<bool> customActionTimeoutEnabled,
  required final pulumi.Input<int> customActionTimeoutInMins,

  /// Days during the week when maintenance should be performed.
  required final pulumi.Input<List<String>> daysOfWeeks,

  /// The window of hours during the day when maintenance should be performed.
  required final pulumi.Input<List<int>> hoursOfDays,

  /// Lead time window allows user to set a lead time to prepare for a down time.
  required final pulumi.Input<int> leadTimeInWeeks,

  /// If true, enables the monthly patching option.
  required final pulumi.Input<bool> monthlyPatchingEnabled,

  /// A `months` block as defined below.
  required final pulumi.Input<List<String>> months,

  /// Cloud Exadata Infrastructure node patching method.
  required final pulumi.Input<String> patchingMode,

  /// The maintenance window scheduling preference.
  required final pulumi.Input<String> preference,

  /// Weeks during the month when maintenance should be performed.
  required final pulumi.Input<List<int>> weeksOfMonths,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customActionTimeoutEnabled': customActionTimeoutEnabled,
      'customActionTimeoutInMins': customActionTimeoutInMins,
      'daysOfWeeks': daysOfWeeks,
      'hoursOfDays': hoursOfDays,
      'leadTimeInWeeks': leadTimeInWeeks,
      'monthlyPatchingEnabled': monthlyPatchingEnabled,
      'months': months,
      'patchingMode': patchingMode,
      'preference': preference,
      'weeksOfMonths': weeksOfMonths,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customActionTimeoutEnabled: pulumi.decodeInput(
        map['customActionTimeoutEnabled'],
        pulumi.decodeBool,
      ),
      customActionTimeoutInMins: pulumi.decodeInput(
        map['customActionTimeoutInMins'],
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
      leadTimeInWeeks: pulumi.decodeInput(
        map['leadTimeInWeeks'],
        pulumi.decodeInt,
      ),
      monthlyPatchingEnabled: pulumi.decodeInput(
        map['monthlyPatchingEnabled'],
        pulumi.decodeBool,
      ),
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
