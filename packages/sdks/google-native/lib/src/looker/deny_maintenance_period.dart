// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'date.dart';
import 'time_of_day.dart';

/// Specifies the maintenance denial period.
class const DenyMaintenancePeriod({
  /// End date of the deny maintenance period.
  required final pulumi.Input<Date> endDate,

  /// Start date of the deny maintenance period.
  required final pulumi.Input<Date> startDate,

  /// Time in UTC when the period starts and ends.
  required final pulumi.Input<TimeOfDay> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endDate': pulumi.Input.mapInputValue<Date, Map<String, dynamic>>(
        endDate,
        (value) => value.toMap(),
      ),
      'startDate': pulumi.Input.mapInputValue<Date, Map<String, dynamic>>(
        startDate,
        (value) => value.toMap(),
      ),
      'time': pulumi.Input.mapInputValue<TimeOfDay, Map<String, dynamic>>(
        time,
        (value) => value.toMap(),
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDate: pulumi.decodeObjectInput(map['endDate'], Date.fromMap),
      startDate: pulumi.decodeObjectInput(map['startDate'], Date.fromMap),
      time: pulumi.decodeObjectInput(map['time'], TimeOfDay.fromMap),
    );
  }
}
