// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'future_reservation_status_last_known_good_state.dart';
import 'future_reservation_status_specific_sku_properties.dart';

class const FutureReservationStatus({
  /// The current status of the requested amendment.
  /// Possible values are: .
  final pulumi.Input<String?>? amendmentStatus,

  /// Fully qualified urls of the automatically created reservations at startTime.
  final pulumi.Input<List<String>?>? autoCreatedReservations,

  /// This count indicates the fulfilled capacity so far. This is set during "PROVISIONING" state. This count also includes capacity delivered as part of existing matching reservations.
  final pulumi.Input<String?>? fulfilledCount,

  /// This field represents the future reservation before an amendment was requested. If the amendment is declined, the Future Reservation will be reverted to the last known good state. The last known good state is not set when updating a future reservation whose Procurement Status is DRAFTING.
  /// Structure is documented below.
  final pulumi.Input<FutureReservationStatusLastKnownGoodState?>?
  lastKnownGoodState,

  /// The lock time of the FutureReservation before an amendment was requested.
  final pulumi.Input<String?>? lockTime,

  /// The status of the last known good state for the Future Reservation
  /// Possible values are: .
  final pulumi.Input<String?>? procurementStatus,

  /// Future Reservation configuration to indicate instance properties and total count.
  /// Structure is documented below.
  final pulumi.Input<FutureReservationStatusSpecificSkuProperties?>?
  specificSkuProperties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amendmentStatus': ?amendmentStatus,
      'autoCreatedReservations': ?autoCreatedReservations,
      'fulfilledCount': ?fulfilledCount,
      'lastKnownGoodState':
          ?pulumi.Input.mapOptionalInputValue<
            FutureReservationStatusLastKnownGoodState,
            Map<String, dynamic>
          >(lastKnownGoodState, (value) => value.toMap()),
      'lockTime': ?lockTime,
      'procurementStatus': ?procurementStatus,
      'specificSkuProperties':
          ?pulumi.Input.mapOptionalInputValue<
            FutureReservationStatusSpecificSkuProperties,
            Map<String, dynamic>
          >(specificSkuProperties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amendmentStatus: pulumi.decodeOptionalInput(
        map['amendmentStatus'],
        pulumi.decodeString,
      ),
      autoCreatedReservations: pulumi.decodeOptionalInput(
        map['autoCreatedReservations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      fulfilledCount: pulumi.decodeOptionalInput(
        map['fulfilledCount'],
        pulumi.decodeString,
      ),
      lastKnownGoodState: pulumi.decodeOptionalObjectInput(
        map['lastKnownGoodState'],
        FutureReservationStatusLastKnownGoodState.fromMap,
      ),
      lockTime: pulumi.decodeOptionalInput(
        map['lockTime'],
        pulumi.decodeString,
      ),
      procurementStatus: pulumi.decodeOptionalInput(
        map['procurementStatus'],
        pulumi.decodeString,
      ),
      specificSkuProperties: pulumi.decodeOptionalObjectInput(
        map['specificSkuProperties'],
        FutureReservationStatusSpecificSkuProperties.fromMap,
      ),
    );
  }
}
