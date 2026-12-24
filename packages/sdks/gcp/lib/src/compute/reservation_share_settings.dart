// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reservation_share_settings_project_map.dart';

class const ReservationShareSettings({
  /// A map of project number and project config. This is only valid when shareType's value is SPECIFIC_PROJECTS.
  /// Structure is documented below.
  final pulumi.Input<List<ReservationShareSettingsProjectMap>?>? projectMaps,

  /// (Optional, Beta)
  /// List of project IDs with which the reservation is shared.
  final pulumi.Input<List<String>?>? projects,

  /// Type of sharing for this shared-reservation
  /// Possible values are: `LOCAL`, `SPECIFIC_PROJECTS`.
  final pulumi.Input<String?>? shareType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectMaps':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReservationShareSettingsProjectMap>,
            List<Map<String, dynamic>>
          >(
            projectMaps,
            (value) =>
                pulumi.Input.encodeList<
                  ReservationShareSettingsProjectMap,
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
          ReservationShareSettingsProjectMap.fromMap,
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
