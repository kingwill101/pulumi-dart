// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_policy_weekly_cycle_day_of_week.dart';

/// Time window specified for weekly operations.
class const ResourcePolicyWeeklyCycle({
  /// Up to 7 intervals/windows, one for each day of the week.
  final pulumi.Input<List<ResourcePolicyWeeklyCycleDayOfWeek>?>? dayOfWeeks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dayOfWeeks':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourcePolicyWeeklyCycleDayOfWeek>,
            List<Map<String, dynamic>>
          >(
            dayOfWeeks,
            (value) =>
                pulumi.Input.encodeList<
                  ResourcePolicyWeeklyCycleDayOfWeek,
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
          ResourcePolicyWeeklyCycleDayOfWeek.fromMap,
        ),
      ),
    );
  }
}
