// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'future_reservation_status_last_known_good_state_future_reservation_specs_share_settings.dart';
import 'future_reservation_status_last_known_good_state_future_reservation_specs_specific_sku_properties.dart';
import 'future_reservation_status_last_known_good_state_future_reservation_specs_time_window.dart';

class const FutureReservationStatusLastKnownGoodStateFutureReservationSpecs({
  /// Settings for sharing the future reservation
  /// Structure is documented below.
  final pulumi.Input<
    FutureReservationStatusLastKnownGoodStateFutureReservationSpecsShareSettings?
  >?
  shareSettings,

  /// Future Reservation configuration to indicate instance properties and total count.
  /// Structure is documented below.
  final pulumi.Input<
    FutureReservationStatusLastKnownGoodStateFutureReservationSpecsSpecificSkuProperties?
  >?
  specificSkuProperties,

  /// Time window for this Future Reservation.
  /// Structure is documented below.
  final pulumi.Input<
    FutureReservationStatusLastKnownGoodStateFutureReservationSpecsTimeWindow?
  >?
  timeWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'shareSettings':
          ?pulumi.Input.mapOptionalInputValue<
            FutureReservationStatusLastKnownGoodStateFutureReservationSpecsShareSettings,
            Map<String, dynamic>
          >(shareSettings, (value) => value.toMap()),
      'specificSkuProperties':
          ?pulumi.Input.mapOptionalInputValue<
            FutureReservationStatusLastKnownGoodStateFutureReservationSpecsSpecificSkuProperties,
            Map<String, dynamic>
          >(specificSkuProperties, (value) => value.toMap()),
      'timeWindow':
          ?pulumi.Input.mapOptionalInputValue<
            FutureReservationStatusLastKnownGoodStateFutureReservationSpecsTimeWindow,
            Map<String, dynamic>
          >(timeWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      shareSettings: pulumi.decodeOptionalObjectInput(
        map['shareSettings'],
        FutureReservationStatusLastKnownGoodStateFutureReservationSpecsShareSettings
            .fromMap,
      ),
      specificSkuProperties: pulumi.decodeOptionalObjectInput(
        map['specificSkuProperties'],
        FutureReservationStatusLastKnownGoodStateFutureReservationSpecsSpecificSkuProperties
            .fromMap,
      ),
      timeWindow: pulumi.decodeOptionalObjectInput(
        map['timeWindow'],
        FutureReservationStatusLastKnownGoodStateFutureReservationSpecsTimeWindow
            .fromMap,
      ),
    );
  }
}
