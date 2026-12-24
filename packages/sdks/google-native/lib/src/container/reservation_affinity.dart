// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reservation_affinity_consume_reservation_type.dart';

/// [ReservationAffinity](https://cloud.google.com/compute/docs/instances/reserving-zonal-resources) is the configuration of desired reservation which instances could take capacity from.
class const ReservationAffinity({
  /// Corresponds to the type of reservation consumption.
  final pulumi.Input<ReservationAffinityConsumeReservationType?>?
  consumeReservationType,

  /// Corresponds to the label key of a reservation resource. To target a SPECIFIC_RESERVATION by name, specify "compute.googleapis.com/reservation-name" as the key and specify the name of your reservation as its value.
  final pulumi.Input<String?>? key,

  /// Corresponds to the label value(s) of reservation resource(s).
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
