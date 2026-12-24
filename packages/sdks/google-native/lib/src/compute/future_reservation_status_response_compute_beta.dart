// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'future_reservation_status_last_known_good_state_response_compute_beta.dart';
import 'future_reservation_status_specific_skuproperties_response_compute_beta.dart';

/// [Output only] Represents status related to the future reservation.
class const FutureReservationStatusResponseComputeBeta({
  /// The current status of the requested amendment.
  required final pulumi.Input<String> amendmentStatus,

  /// Fully qualified urls of the automatically created reservations at start_time.
  required final pulumi.Input<List<String>> autoCreatedReservations,

  /// This count indicates the fulfilled capacity so far. This is set during "PROVISIONING" state. This count also includes capacity delivered as part of existing matching reservations.
  required final pulumi.Input<String> fulfilledCount,

  /// This field represents the future reservation before an amendment was requested. If the amendment is declined, the Future Reservation will be reverted to the last known good state. The last known good state is not set when updating a future reservation whose Procurement Status is DRAFTING.
  required final pulumi.Input<
    FutureReservationStatusLastKnownGoodStateResponseComputeBeta
  >
  lastKnownGoodState,

  /// Time when Future Reservation would become LOCKED, after which no modifications to Future Reservation will be allowed. Applicable only after the Future Reservation is in the APPROVED state. The lock_time is an RFC3339 string. The procurement_status will transition to PROCURING state at this time.
  required final pulumi.Input<String> lockTime,

  /// Current state of this Future Reservation
  required final pulumi.Input<String> procurementStatus,
  required final pulumi.Input<
    FutureReservationStatusSpecificSKUPropertiesResponseComputeBeta
  >
  specificSkuProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amendmentStatus': amendmentStatus,
      'autoCreatedReservations': autoCreatedReservations,
      'fulfilledCount': fulfilledCount,
      'lastKnownGoodState':
          pulumi.Input.mapInputValue<
            FutureReservationStatusLastKnownGoodStateResponseComputeBeta,
            Map<String, dynamic>
          >(lastKnownGoodState, (value) => value.toMap()),
      'lockTime': lockTime,
      'procurementStatus': procurementStatus,
      'specificSkuProperties':
          pulumi.Input.mapInputValue<
            FutureReservationStatusSpecificSKUPropertiesResponseComputeBeta,
            Map<String, dynamic>
          >(specificSkuProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amendmentStatus: pulumi.decodeInput(
        map['amendmentStatus'],
        pulumi.decodeString,
      ),
      autoCreatedReservations: pulumi.decodeInput(
        map['autoCreatedReservations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fulfilledCount: pulumi.decodeInput(
        map['fulfilledCount'],
        pulumi.decodeString,
      ),
      lastKnownGoodState: pulumi.decodeObjectInput(
        map['lastKnownGoodState'],
        FutureReservationStatusLastKnownGoodStateResponseComputeBeta.fromMap,
      ),
      lockTime: pulumi.decodeInput(map['lockTime'], pulumi.decodeString),
      procurementStatus: pulumi.decodeInput(
        map['procurementStatus'],
        pulumi.decodeString,
      ),
      specificSkuProperties: pulumi.decodeObjectInput(
        map['specificSkuProperties'],
        FutureReservationStatusSpecificSKUPropertiesResponseComputeBeta.fromMap,
      ),
    );
  }
}
