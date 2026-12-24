// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_reservation_share_setting_project_map.dart';

class const GetReservationShareSetting({
  /// A map of project number and project config. This is only valid when shareType's value is SPECIFIC_PROJECTS.
  required final pulumi.Input<List<GetReservationShareSettingProjectMap>>
  projectMaps,

  /// List of project IDs with which the reservation is shared.
  required final pulumi.Input<List<String>> projects,

  /// Type of sharing for this shared-reservation Possible values: ["LOCAL", "SPECIFIC_PROJECTS"]
  required final pulumi.Input<String> shareType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectMaps':
          pulumi.Input.mapInputValue<
            List<GetReservationShareSettingProjectMap>,
            List<Map<String, dynamic>>
          >(
            projectMaps,
            (value) =>
                pulumi.Input.encodeList<
                  GetReservationShareSettingProjectMap,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'projects': projects,
      'shareType': shareType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectMaps: pulumi.decodeInput(
        map['projectMaps'],
        (value) => pulumi.decodeObjectList(
          value,
          GetReservationShareSettingProjectMap.fromMap,
        ),
      ),
      projects: pulumi.decodeInput(
        map['projects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      shareType: pulumi.decodeInput(map['shareType'], pulumi.decodeString),
    );
  }
}
