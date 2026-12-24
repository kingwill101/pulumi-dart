// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The share setting for reservations and sole tenancy node groups.
class const ShareSettingsResponse({
  /// A map of folder id and folder config to specify consumer projects for this shared-reservation. This is only valid when share_type's value is DIRECT_PROJECTS_UNDER_SPECIFIC_FOLDERS. Folder id should be a string of number, and without "folders/" prefix.
  required final pulumi.Input<Map<String, String>> folderMap,

  /// A map of project id and project config. This is only valid when share_type's value is SPECIFIC_PROJECTS.
  required final pulumi.Input<Map<String, String>> projectMap,

  /// A List of Project names to specify consumer projects for this shared-reservation. This is only valid when share_type's value is SPECIFIC_PROJECTS.
  required final pulumi.Input<List<String>> projects,

  /// Type of sharing for this shared-reservation
  required final pulumi.Input<String> shareType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'folderMap': folderMap,
      'projectMap': projectMap,
      'projects': projects,
      'shareType': shareType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      folderMap: pulumi.decodeInput(
        map['folderMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      projectMap: pulumi.decodeInput(
        map['projectMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      projects: pulumi.decodeInput(
        map['projects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      shareType: pulumi.decodeInput(map['shareType'], pulumi.decodeString),
    );
  }
}
