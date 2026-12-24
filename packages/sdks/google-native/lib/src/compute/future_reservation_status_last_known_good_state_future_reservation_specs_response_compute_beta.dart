// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'future_reservation_specific_skuproperties_response_compute_beta.dart';
import 'future_reservation_time_window_response_compute_beta.dart';
import 'share_settings_response_compute_beta.dart';

/// The properties of the last known good state for the Future Reservation.
class const FutureReservationStatusLastKnownGoodStateFutureReservationSpecsResponseComputeBeta({
  /// The previous share settings of the Future Reservation.
  required final pulumi.Input<ShareSettingsResponseComputeBeta> shareSettings,

  /// The previous instance related properties of the Future Reservation.
  required final pulumi.Input<
    FutureReservationSpecificSKUPropertiesResponseComputeBeta
  >
  specificSkuProperties,

  /// The previous time window of the Future Reservation.
  required final pulumi.Input<FutureReservationTimeWindowResponseComputeBeta>
  timeWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'shareSettings':
          pulumi.Input.mapInputValue<
            ShareSettingsResponseComputeBeta,
            Map<String, dynamic>
          >(shareSettings, (value) => value.toMap()),
      'specificSkuProperties':
          pulumi.Input.mapInputValue<
            FutureReservationSpecificSKUPropertiesResponseComputeBeta,
            Map<String, dynamic>
          >(specificSkuProperties, (value) => value.toMap()),
      'timeWindow':
          pulumi.Input.mapInputValue<
            FutureReservationTimeWindowResponseComputeBeta,
            Map<String, dynamic>
          >(timeWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      shareSettings: pulumi.decodeObjectInput(
        map['shareSettings'],
        ShareSettingsResponseComputeBeta.fromMap,
      ),
      specificSkuProperties: pulumi.decodeObjectInput(
        map['specificSkuProperties'],
        FutureReservationSpecificSKUPropertiesResponseComputeBeta.fromMap,
      ),
      timeWindow: pulumi.decodeObjectInput(
        map['timeWindow'],
        FutureReservationTimeWindowResponseComputeBeta.fromMap,
      ),
    );
  }
}
