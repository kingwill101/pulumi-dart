// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'share_settings_share_type_compute_beta.dart';

/// The share setting for reservations and sole tenancy node groups.
class const ShareSettingsComputeBeta({
  /// A map of project id and project config. This is only valid when share_type's value is SPECIFIC_PROJECTS.
  final pulumi.Input<Map<String, String>?>? projectMap,

  /// A List of Project names to specify consumer projects for this shared-reservation. This is only valid when share_type's value is SPECIFIC_PROJECTS.
  final pulumi.Input<List<String>?>? projects,

  /// Type of sharing for this shared-reservation
  final pulumi.Input<ShareSettingsShareTypeComputeBeta?>? shareType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectMap': ?projectMap,
      'projects': ?projects,
      'shareType':
          ?pulumi.Input.mapOptionalInputValue<
            ShareSettingsShareTypeComputeBeta,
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
      projects: pulumi.decodeOptionalInput(
        map['projects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      shareType: pulumi.decodeEnumOptionalInput(
        map['shareType'],
        ShareSettingsShareTypeComputeBeta.fromValue,
      ),
    );
  }
}
