// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reservation_affinity_consume_reservation_type_dataproc_v1beta2.dart';

/// Reservation Affinity for consuming Zonal reservation.
class const ReservationAffinityDataprocV1beta2({
  /// Optional. Type of reservation to consume
  final pulumi.Input<ReservationAffinityConsumeReservationTypeDataprocV1beta2?>?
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
            ReservationAffinityConsumeReservationTypeDataprocV1beta2,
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
        ReservationAffinityConsumeReservationTypeDataprocV1beta2.fromValue,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
