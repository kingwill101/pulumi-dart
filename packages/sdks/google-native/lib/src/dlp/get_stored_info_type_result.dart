// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_privacy_dlp_v2_stored_info_type_version_response.dart';

/// Result data returned by getStoredInfoType.
class const GetStoredInfoTypeResult({
  /// Current version of the stored info type.
  final GooglePrivacyDlpV2StoredInfoTypeVersionResponse? currentVersion,

  /// Resource name.
  final String? name,

  /// Pending versions of the stored info type. Empty if no versions are pending.
  final List<GooglePrivacyDlpV2StoredInfoTypeVersionResponse>? pendingVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentVersion': ?currentVersion?.toMap(),
      'name': ?name,
      'pendingVersions': ?switch (pendingVersions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GooglePrivacyDlpV2StoredInfoTypeVersionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentVersion: pulumi.decodeNullableObject(
        map['currentVersion'],
        GooglePrivacyDlpV2StoredInfoTypeVersionResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pendingVersions: pulumi.decodeOptional(
        map['pendingVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          GooglePrivacyDlpV2StoredInfoTypeVersionResponse.fromMap,
        ),
      ),
    );
  }
}
