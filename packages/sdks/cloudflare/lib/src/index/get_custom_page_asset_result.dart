// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCustomPageAsset.
class const GetCustomPageAssetResult({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final String? accountId,

  /// The unique name of the custom asset. Can only contain letters (A-Z, a-z), numbers (0-9), and underscores (_).
  final String? assetName,

  /// A short description of the custom asset.
  final String? description,

  /// The unique name of the custom asset. Can only contain letters (A-Z, a-z), numbers (0-9), and underscores (_).
  final String? id,
  final String? lastUpdated,

  /// The unique name of the custom asset. Can only contain letters (A-Z, a-z), numbers (0-9), and underscores (_).
  final String? name,

  /// The size of the asset content in bytes.
  final int? sizeBytes,

  /// The URL where the asset content is fetched from.
  final String? url,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'assetName': ?assetName,
      'description': ?description,
      'id': ?id,
      'lastUpdated': ?lastUpdated,
      'name': ?name,
      'sizeBytes': ?sizeBytes,
      'url': ?url,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      assetName: pulumi.decodeOptional(map['assetName'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdated: pulumi.decodeOptional(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      sizeBytes: pulumi.decodeOptional(map['sizeBytes'], pulumi.decodeInt),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
