// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getLab.
class const GetLabResult({
  /// The ID of the Storage Account used for Artifact Storage.
  final String? artifactsStorageAccountId,

  /// The ID of the Default Premium Storage Account for this Dev Test Lab.
  final String? defaultPremiumStorageAccountId,

  /// The ID of the Default Storage Account for this Dev Test Lab.
  final String? defaultStorageAccountId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The ID of the Key used for this Dev Test Lab.
  final String? keyVaultId,

  /// The Azure location where the Dev Test Lab exists.
  final String? location,
  final String? name,

  /// The ID of the Storage Account used for Storage of Premium Data Disk.
  final String? premiumDataDiskStorageAccountId,
  final String? resourceGroupName,

  /// The type of storage used by the Dev Test Lab.
  final String? storageType,

  /// A mapping of tags to assign to the resource.
  final Map<String, String>? tags,

  /// The unique immutable identifier of the Dev Test Lab.
  final String? uniqueIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactsStorageAccountId': ?artifactsStorageAccountId,
      'defaultPremiumStorageAccountId': ?defaultPremiumStorageAccountId,
      'defaultStorageAccountId': ?defaultStorageAccountId,
      'id': ?id,
      'keyVaultId': ?keyVaultId,
      'location': ?location,
      'name': ?name,
      'premiumDataDiskStorageAccountId': ?premiumDataDiskStorageAccountId,
      'resourceGroupName': ?resourceGroupName,
      'storageType': ?storageType,
      'tags': ?tags,
      'uniqueIdentifier': ?uniqueIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactsStorageAccountId: pulumi.decodeOptional(
        map['artifactsStorageAccountId'],
        pulumi.decodeString,
      ),
      defaultPremiumStorageAccountId: pulumi.decodeOptional(
        map['defaultPremiumStorageAccountId'],
        pulumi.decodeString,
      ),
      defaultStorageAccountId: pulumi.decodeOptional(
        map['defaultStorageAccountId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVaultId: pulumi.decodeOptional(map['keyVaultId'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      premiumDataDiskStorageAccountId: pulumi.decodeOptional(
        map['premiumDataDiskStorageAccountId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageType: pulumi.decodeOptional(
        map['storageType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uniqueIdentifier: pulumi.decodeOptional(
        map['uniqueIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
