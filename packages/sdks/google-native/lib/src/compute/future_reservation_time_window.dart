// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration.dart';

class const FutureReservationTimeWindow({
  final pulumi.Input<Duration?>? duration,
  final pulumi.Input<String?>? endTime,

  /// Start time of the Future Reservation. The start_time is an RFC3339 string.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration':
          ?pulumi.Input.mapOptionalInputValue<Duration, Map<String, dynamic>>(
            duration,
            (value) => value.toMap(),
          ),
      'endTime': ?endTime,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalObjectInput(
        map['duration'],
        Duration.fromMap,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
