// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'future_reservation_status_last_known_good_state_future_reservation_specs_response_compute_beta.dart';

/// The state that the future reservation will be reverted to should the amendment be declined.
class const FutureReservationStatusLastKnownGoodStateResponseComputeBeta({
  /// The description of the FutureReservation before an amendment was requested.
  required final pulumi.Input<String> description,
  required final pulumi.Input<
    FutureReservationStatusLastKnownGoodStateFutureReservationSpecsResponseComputeBeta
  >
  futureReservationSpecs,

  /// The lock time of the FutureReservation before an amendment was requested.
  required final pulumi.Input<String> lockTime,

  /// The name prefix of the Future Reservation before an amendment was requested.
  required final pulumi.Input<String> namePrefix,

  /// The status of the last known good state for the Future Reservation.
  required final pulumi.Input<String> procurementStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': description,
      'futureReservationSpecs':
          pulumi.Input.mapInputValue<
            FutureReservationStatusLastKnownGoodStateFutureReservationSpecsResponseComputeBeta,
            Map<String, dynamic>
          >(futureReservationSpecs, (value) => value.toMap()),
      'lockTime': lockTime,
      'namePrefix': namePrefix,
      'procurementStatus': procurementStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      futureReservationSpecs: pulumi.decodeObjectInput(
        map['futureReservationSpecs'],
        FutureReservationStatusLastKnownGoodStateFutureReservationSpecsResponseComputeBeta
            .fromMap,
      ),
      lockTime: pulumi.decodeInput(map['lockTime'], pulumi.decodeString),
      namePrefix: pulumi.decodeInput(map['namePrefix'], pulumi.decodeString),
      procurementStatus: pulumi.decodeInput(
        map['procurementStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
