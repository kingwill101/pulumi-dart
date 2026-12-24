// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccessPackageCatalog.
class const GetAccessPackageCatalogResult({
  /// The description of the access package catalog.
  final String? description,
  final String? displayName,

  /// Whether the access packages in this catalog can be requested by users outside the tenant.
  final bool? externallyVisible,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? objectId,

  /// Whether the access packages in this catalog are available for management.
  final bool? published,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'externallyVisible': ?externallyVisible,
      'id': ?id,
      'objectId': ?objectId,
      'published': ?published,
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
      externallyVisible: pulumi.decodeOptional(
        map['externallyVisible'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      objectId: pulumi.decodeOptional(map['objectId'], pulumi.decodeString),
      published: pulumi.decodeOptional(map['published'], pulumi.decodeBool),
    );
  }
}
