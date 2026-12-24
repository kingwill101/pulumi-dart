// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscale_time_and_capacity.dart';

/// Parameters for a schedule-based autoscale rule, consisting of an array of days + a time and capacity
class const AutoscaleSchedule({
  /// Days of the week for a schedule-based autoscale rule
  final pulumi.Input<List<dynamic>?>? days,

  /// Time and capacity for a schedule-based autoscale rule
  final pulumi.Input<AutoscaleTimeAndCapacity?>? timeAndCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'days': ?days,
      'timeAndCapacity':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscaleTimeAndCapacity,
            Map<String, dynamic>
          >(timeAndCapacity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(
        map['days'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      timeAndCapacity: pulumi.decodeOptionalObjectInput(
        map['timeAndCapacity'],
        AutoscaleTimeAndCapacity.fromMap,
      ),
    );
  }
}
