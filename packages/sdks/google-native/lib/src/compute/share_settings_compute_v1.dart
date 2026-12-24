// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'share_settings_share_type_compute_v1.dart';

/// The share setting for reservations and sole tenancy node groups.
class const ShareSettingsComputeV1({
  /// A map of project id and project config. This is only valid when share_type's value is SPECIFIC_PROJECTS.
  final pulumi.Input<Map<String, String>?>? projectMap,

  /// Type of sharing for this shared-reservation
  final pulumi.Input<ShareSettingsShareTypeComputeV1?>? shareType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectMap': ?projectMap,
      'shareType':
          ?pulumi.Input.mapOptionalInputValue<
            ShareSettingsShareTypeComputeV1,
            String
          >(shareType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectMap: pulumi.decodeOptionalInput(
        map['projectMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      shareType: pulumi.decodeEnumOptionalInput(
        map['shareType'],
        ShareSettingsShareTypeComputeV1.fromValue,
      ),
    );
  }
}
