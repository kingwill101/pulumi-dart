// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCloudforceOneRequestAsset.
class const GetCloudforceOneRequestAssetResult({
  /// Identifier.
  final String? accountId,

  /// UUID.
  final String? assetId,

  /// Defines the asset creation time.
  final String? created,

  /// Asset description.
  final String? description,

  /// Asset file type.
  final String? fileType,

  /// UUID.
  final String? id,

  /// Asset name.
  final String? name,

  /// UUID.
  final String? requestId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'assetId': ?assetId,
      'created': ?created,
      'description': ?description,
      'fileType': ?fileType,
      'id': ?id,
      'name': ?name,
      'requestId': ?requestId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      assetId: pulumi.decodeOptional(map['assetId'], pulumi.decodeString),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      fileType: pulumi.decodeOptional(map['fileType'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      requestId: pulumi.decodeOptional(map['requestId'], pulumi.decodeString),
    );
  }
}
