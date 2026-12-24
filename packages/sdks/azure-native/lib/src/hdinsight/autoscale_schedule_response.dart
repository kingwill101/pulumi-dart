// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscale_time_and_capacity_response.dart';

/// Parameters for a schedule-based autoscale rule, consisting of an array of days + a time and capacity
class const AutoscaleScheduleResponse({
  /// Days of the week for a schedule-based autoscale rule
  final pulumi.Input<List<String>?>? days,

  /// Time and capacity for a schedule-based autoscale rule
  final pulumi.Input<AutoscaleTimeAndCapacityResponse?>? timeAndCapacity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'days': ?days,
      'timeAndCapacity':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscaleTimeAndCapacityResponse,
            Map<String, dynamic>
          >(timeAndCapacity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      days: pulumi.decodeOptionalInput(
        map['days'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeAndCapacity: pulumi.decodeOptionalObjectInput(
        map['timeAndCapacity'],
        AutoscaleTimeAndCapacityResponse.fromMap,
      ),
    );
  }
}
