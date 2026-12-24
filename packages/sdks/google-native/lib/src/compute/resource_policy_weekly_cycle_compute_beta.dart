// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_weekly_cycle_day_of_week_compute_beta.dart';

/// Time window specified for weekly operations.
class const ResourcePolicyWeeklyCycleComputeBeta({
  /// Up to 7 intervals/windows, one for each day of the week.
  final pulumi.Input<List<ResourcePolicyWeeklyCycleDayOfWeekComputeBeta>?>?
  dayOfWeeks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeeks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourcePolicyWeeklyCycleDayOfWeekComputeBeta>,
            List<Map<String, dynamic>>
          >(
            dayOfWeeks,
            (value) =>
                pulumi.Input.encodeList<
                  ResourcePolicyWeeklyCycleDayOfWeekComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dayOfWeeks: pulumi.decodeOptionalInput(
        map['dayOfWeeks'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourcePolicyWeeklyCycleDayOfWeekComputeBeta.fromMap,
        ),
      ),
    );
  }
}
