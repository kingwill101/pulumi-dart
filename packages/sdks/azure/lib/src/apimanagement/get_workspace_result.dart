// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkspace.
class const GetWorkspaceResult({
  final String? apiManagementId,

  /// The display name of the API Management Workspace.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementId': ?apiManagementId,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementId: pulumi.decodeOptional(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
    );
  }
}
