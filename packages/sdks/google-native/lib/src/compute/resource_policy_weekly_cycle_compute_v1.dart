// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_weekly_cycle_day_of_week_compute_v1.dart';

/// Time window specified for weekly operations.
class const ResourcePolicyWeeklyCycleComputeV1({
  /// Up to 7 intervals/windows, one for each day of the week.
  final pulumi.Input<List<ResourcePolicyWeeklyCycleDayOfWeekComputeV1>?>?
  dayOfWeeks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeeks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourcePolicyWeeklyCycleDayOfWeekComputeV1>,
            List<Map<String, dynamic>>
          >(
            dayOfWeeks,
            (value) =>
                pulumi.Input.encodeList<
                  ResourcePolicyWeeklyCycleDayOfWeekComputeV1,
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
          ResourcePolicyWeeklyCycleDayOfWeekComputeV1.fromMap,
        ),
      ),
    );
  }
}
