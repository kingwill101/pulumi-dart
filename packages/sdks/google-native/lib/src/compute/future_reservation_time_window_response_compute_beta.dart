// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response_compute_beta.dart';

class const FutureReservationTimeWindowResponseComputeBeta({
  required final pulumi.Input<DurationResponseComputeBeta> duration,
  required final pulumi.Input<String> endTime,

  /// Start time of the Future Reservation. The start_time is an RFC3339 string.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration':
          pulumi.Input.mapInputValue<
            DurationResponseComputeBeta,
            Map<String, dynamic>
          >(duration, (value) => value.toMap()),
      'endTime': endTime,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeObjectInput(
        map['duration'],
        DurationResponseComputeBeta.fromMap,
      ),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
