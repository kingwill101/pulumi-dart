// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reservation_affinity_consume_reservation_type.dart';

/// Reservation Affinity for consuming Zonal reservation.
class const ReservationAffinity({
  /// Optional. Type of reservation to consume
  final pulumi.Input<ReservationAffinityConsumeReservationType?>?
  consumeReservationType,

  /// Optional. Corresponds to the label key of reservation resource.
  final pulumi.Input<String?>? key,

  /// Optional. Corresponds to the label values of reservation resource.
  final pulumi.Input<List<String>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumeReservationType':
          ?pulumi.Input.mapOptionalInputValue<
            ReservationAffinityConsumeReservationType,
            String
          >(consumeReservationType, (value) => value.wireValue),
      'key': ?key,
      'values': ?values,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumeReservationType: pulumi.decodeEnumOptionalInput(
        map['consumeReservationType'],
        ReservationAffinityConsumeReservationType.fromValue,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
