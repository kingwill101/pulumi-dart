// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'future_reservation_specific_skuproperties_response.dart';
import 'future_reservation_time_window_response.dart';
import 'share_settings_response.dart';

/// The properties of the last known good state for the Future Reservation.
class const FutureReservationStatusLastKnownGoodStateFutureReservationSpecsResponse({
  /// The previous share settings of the Future Reservation.
  required final pulumi.Input<ShareSettingsResponse> shareSettings,

  /// The previous instance related properties of the Future Reservation.
  required final pulumi.Input<FutureReservationSpecificSKUPropertiesResponse>
  specificSkuProperties,

  /// The previous time window of the Future Reservation.
  required final pulumi.Input<FutureReservationTimeWindowResponse> timeWindow,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'shareSettings':
          pulumi.Input.mapInputValue<
            ShareSettingsResponse,
            Map<String, dynamic>
          >(shareSettings, (value) => value.toMap()),
      'specificSkuProperties':
          pulumi.Input.mapInputValue<
            FutureReservationSpecificSKUPropertiesResponse,
            Map<String, dynamic>
          >(specificSkuProperties, (value) => value.toMap()),
      'timeWindow':
          pulumi.Input.mapInputValue<
            FutureReservationTimeWindowResponse,
            Map<String, dynamic>
          >(timeWindow, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      shareSettings: pulumi.decodeObjectInput(
        map['shareSettings'],
        ShareSettingsResponse.fromMap,
      ),
      specificSkuProperties: pulumi.decodeObjectInput(
        map['specificSkuProperties'],
        FutureReservationSpecificSKUPropertiesResponse.fromMap,
      ),
      timeWindow: pulumi.decodeObjectInput(
        map['timeWindow'],
        FutureReservationTimeWindowResponse.fromMap,
      ),
    );
  }
}
