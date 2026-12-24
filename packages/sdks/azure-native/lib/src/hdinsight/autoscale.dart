// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscale_capacity.dart';
import 'autoscale_recurrence.dart';

/// The autoscale request parameters
class const Autoscale({
  /// Parameters for load-based autoscale
  final pulumi.Input<AutoscaleCapacity?>? capacity,

  /// Parameters for schedule-based autoscale
  final pulumi.Input<AutoscaleRecurrence?>? recurrence,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscaleCapacity,
            Map<String, dynamic>
          >(capacity, (value) => value.toMap()),
      'recurrence':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscaleRecurrence,
            Map<String, dynamic>
          >(recurrence, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalObjectInput(
        map['capacity'],
        AutoscaleCapacity.fromMap,
      ),
      recurrence: pulumi.decodeOptionalObjectInput(
        map['recurrence'],
        AutoscaleRecurrence.fromMap,
      ),
    );
  }
}
