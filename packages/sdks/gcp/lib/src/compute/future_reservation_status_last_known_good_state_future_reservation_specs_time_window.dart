// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'future_reservation_status_last_known_good_state_future_reservation_specs_time_window_duration.dart';

class const FutureReservationStatusLastKnownGoodStateFutureReservationSpecsTimeWindow({
  /// Duration of the future reservation
  /// Structure is documented below.
  final pulumi.Input<
    FutureReservationStatusLastKnownGoodStateFutureReservationSpecsTimeWindowDuration?
  >?
  duration,

  /// End time of the future reservation in RFC3339 format.
  final pulumi.Input<String?>? endTime,

  /// Start time of the future reservation in RFC3339 format.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration':
          ?pulumi.Input.mapOptionalInputValue<
            FutureReservationStatusLastKnownGoodStateFutureReservationSpecsTimeWindowDuration,
            Map<String, dynamic>
          >(duration, (value) => value.toMap()),
      'endTime': ?endTime,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalObjectInput(
        map['duration'],
        FutureReservationStatusLastKnownGoodStateFutureReservationSpecsTimeWindowDuration
            .fromMap,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
