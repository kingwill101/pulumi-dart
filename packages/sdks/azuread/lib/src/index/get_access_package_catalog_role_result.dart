// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccessPackageCatalogRole.
class const GetAccessPackageCatalogRoleResult({
  /// The description of the role.
  final String? description,

  /// The display name of the role.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The object ID of the role.
  final String? objectId,

  /// The object ID of the role.
  final String? templateId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'id': ?id,
      'objectId': ?objectId,
      'templateId': ?templateId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      templateId: pulumi.decodeOptional(map['templateId'], pulumi.decodeString),
    );
  }
}
