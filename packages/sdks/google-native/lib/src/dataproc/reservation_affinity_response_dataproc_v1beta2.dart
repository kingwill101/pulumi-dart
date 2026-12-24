// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Reservation Affinity for consuming Zonal reservation.
class const ReservationAffinityResponseDataprocV1beta2({
  /// Optional. Type of reservation to consume
  required final pulumi.Input<String> consumeReservationType,

  /// Optional. Corresponds to the label key of reservation resource.
  required final pulumi.Input<String> key,

  /// Optional. Corresponds to the label values of reservation resource.
  required final pulumi.Input<List<String>> values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumeReservationType': consumeReservationType,
      'key': key,
      'values': values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumeReservationType: pulumi.decodeInput(
        map['consumeReservationType'],
        pulumi.decodeString,
      ),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      values: pulumi.decodeInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
