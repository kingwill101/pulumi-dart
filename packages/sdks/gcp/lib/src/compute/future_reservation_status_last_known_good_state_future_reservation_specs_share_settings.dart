// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'future_reservation_status_last_known_good_state_future_reservation_specs_share_settings_project_map.dart';

class const FutureReservationStatusLastKnownGoodStateFutureReservationSpecsShareSettings({
  /// A map of project id and project config. This is only valid when shareType's value is SPECIFIC_PROJECTS.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      FutureReservationStatusLastKnownGoodStateFutureReservationSpecsShareSettingsProjectMap
    >?
  >?
  projectMaps,

  /// list of Project names to specify consumer projects for this shared-reservation. This is only valid when shareType's value is SPECIFIC_PROJECTS.
  final pulumi.Input<List<String>?>? projects,

  /// Type of sharing for this future reservation.
  /// Possible values are: `LOCAL`, `SPECIFIC_PROJECTS`.
  final pulumi.Input<String?>? shareType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectMaps':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              FutureReservationStatusLastKnownGoodStateFutureReservationSpecsShareSettingsProjectMap
            >,
            List<Map<String, dynamic>>
          >(
            projectMaps,
            (value) =>
                pulumi.Input.encodeList<
                  FutureReservationStatusLastKnownGoodStateFutureReservationSpecsShareSettingsProjectMap,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'projects': ?projects,
      'shareType': ?shareType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectMaps: pulumi.decodeOptionalInput(
        map['projectMaps'],
        (value) => pulumi.decodeObjectList(
          value,
          FutureReservationStatusLastKnownGoodStateFutureReservationSpecsShareSettingsProjectMap
              .fromMap,
        ),
      ),
      projects: pulumi.decodeOptionalInput(
        map['projects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      shareType: pulumi.decodeOptionalInput(
        map['shareType'],
        pulumi.decodeString,
      ),
    );
  }
}
