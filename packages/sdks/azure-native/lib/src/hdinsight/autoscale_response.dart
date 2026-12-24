// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscale_capacity_response.dart';
import 'autoscale_recurrence_response.dart';

/// The autoscale request parameters
class const AutoscaleResponse({
  /// Parameters for load-based autoscale
  final pulumi.Input<AutoscaleCapacityResponse?>? capacity,

  /// Parameters for schedule-based autoscale
  final pulumi.Input<AutoscaleRecurrenceResponse?>? recurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscaleCapacityResponse,
            Map<String, dynamic>
          >(capacity, (value) => value.toMap()),
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscaleRecurrenceResponse,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalObjectInput(
        map['capacity'],
        AutoscaleCapacityResponse.fromMap,
      ),
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        AutoscaleRecurrenceResponse.fromMap,
      ),
    );
  }
}
