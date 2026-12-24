// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'share_settings_share_type.dart';

/// The share setting for reservations and sole tenancy node groups.
class const ShareSettings({
  /// A map of folder id and folder config to specify consumer projects for this shared-reservation. This is only valid when share_type's value is DIRECT_PROJECTS_UNDER_SPECIFIC_FOLDERS. Folder id should be a string of number, and without "folders/" prefix.
  final pulumi.Input<Map<String, String>?>? folderMap,

  /// A map of project id and project config. This is only valid when share_type's value is SPECIFIC_PROJECTS.
  final pulumi.Input<Map<String, String>?>? projectMap,

  /// A List of Project names to specify consumer projects for this shared-reservation. This is only valid when share_type's value is SPECIFIC_PROJECTS.
  final pulumi.Input<List<String>?>? projects,

  /// Type of sharing for this shared-reservation
  final pulumi.Input<ShareSettingsShareType?>? shareType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'folderMap': ?folderMap,
      'projectMap': ?projectMap,
      'projects': ?projects,
      'shareType':
          ?pulumi.Input.mapOptionalInputValue<ShareSettingsShareType, String>(
            shareType,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folderMap: pulumi.decodeOptionalInput(
        map['folderMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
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
        ShareSettingsShareType.fromValue,
      ),
    );
  }
}
