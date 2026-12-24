// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getFolder.
class const GetFolderResult({
  /// Optional capabilities configured for this folder.
  final List<String>? configuredCapabilities,

  /// Timestamp when the Organization was created. A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds. Example: "2014-10-02T15:01:23.045123456Z".
  final String? createTime,
  final String? deletionPolicy,
  final bool? deletionProtection,

  /// The folder's display name.
  final String? displayName,
  final String? folder,
  final String? folderId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The Folder's current lifecycle state.
  final String? lifecycleState,
  final bool? lookupOrganization,

  /// Management Project associated with this folder (if capability is enabled).
  final String? managementProject,

  /// The resource name of the Folder in the form `folders/{folder_id}`.
  final String? name,

  /// If `lookupOrganization` is enable, the resource name of the Organization that the folder belongs.
  final String? organization,

  /// The resource name of the parent Folder or Organization.
  final String? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuredCapabilities': ?configuredCapabilities,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'displayName': ?displayName,
      'folder': ?folder,
      'folderId': ?folderId,
      'id': ?id,
      'lifecycleState': ?lifecycleState,
      'lookupOrganization': ?lookupOrganization,
      'managementProject': ?managementProject,
      'name': ?name,
      'organization': ?organization,
      'parent': ?parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuredCapabilities: pulumi.decodeOptional(
        map['configuredCapabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptional(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      folder: pulumi.decodeOptional(map['folder'], pulumi.decodeString),
      folderId: pulumi.decodeOptional(map['folderId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lifecycleState: pulumi.decodeOptional(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      lookupOrganization: pulumi.decodeOptional(
        map['lookupOrganization'],
        pulumi.decodeBool,
      ),
      managementProject: pulumi.decodeOptional(
        map['managementProject'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      organization: pulumi.decodeOptional(
        map['organization'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeOptional(map['parent'], pulumi.decodeString),
    );
  }
}
