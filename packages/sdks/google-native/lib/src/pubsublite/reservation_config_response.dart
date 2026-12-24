// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The settings for this topic's Reservation usage.
class const ReservationConfigResponse({
  /// The Reservation to use for this topic's throughput capacity. Structured like: projects/{project_number}/locations/{location}/reservations/{reservation_id}
  required final pulumi.Input<String> throughputReservation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'throughputReservation': throughputReservation};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      throughputReservation: pulumi.decodeInput(
        map['throughputReservation'],
        pulumi.decodeString,
      ),
    );
  }
}
