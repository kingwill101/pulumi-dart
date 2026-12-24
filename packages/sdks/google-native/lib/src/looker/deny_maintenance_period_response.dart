// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'date_response.dart';
import 'time_of_day_response.dart';

/// Specifies the maintenance denial period.
class const DenyMaintenancePeriodResponse({
  /// End date of the deny maintenance period.
  required final pulumi.Input<DateResponse> endDate,

  /// Start date of the deny maintenance period.
  required final pulumi.Input<DateResponse> startDate,

  /// Time in UTC when the period starts and ends.
  required final pulumi.Input<TimeOfDayResponse> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endDate': pulumi.Input.mapInputValue<DateResponse, Map<String, dynamic>>(
        endDate,
        (value) => value.toMap(),
      ),
      'startDate':
          pulumi.Input.mapInputValue<DateResponse, Map<String, dynamic>>(
            startDate,
            (value) => value.toMap(),
          ),
      'time':
          pulumi.Input.mapInputValue<TimeOfDayResponse, Map<String, dynamic>>(
            time,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDate: pulumi.decodeObjectInput(map['endDate'], DateResponse.fromMap),
      startDate: pulumi.decodeObjectInput(
        map['startDate'],
        DateResponse.fromMap,
      ),
      time: pulumi.decodeObjectInput(map['time'], TimeOfDayResponse.fromMap),
    );
  }
}
