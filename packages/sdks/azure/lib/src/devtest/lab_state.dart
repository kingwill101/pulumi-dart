// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Lab resources.
class const LabState({
  /// The ID of the Storage Account used for Artifact Storage.
  final pulumi.Input<String?>? artifactsStorageAccountId,

  /// The ID of the Default Premium Storage Account for this Dev Test Lab.
  final pulumi.Input<String?>? defaultPremiumStorageAccountId,

  /// The ID of the Default Storage Account for this Dev Test Lab.
  final pulumi.Input<String?>? defaultStorageAccountId,

  /// The ID of the Key used for this Dev Test Lab.
  final pulumi.Input<String?>? keyVaultId,

  /// Specifies the supported Azure location where the Dev Test Lab should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of the Dev Test Lab. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Storage Account used for Storage of Premium Data Disk.
  final pulumi.Input<String?>? premiumDataDiskStorageAccountId,

  /// The name of the resource group under which the Dev Test Lab resource has to be created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The unique immutable identifier of the Dev Test Lab.
  final pulumi.Input<String?>? uniqueIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactsStorageAccountId': ?artifactsStorageAccountId,
      'defaultPremiumStorageAccountId': ?defaultPremiumStorageAccountId,
      'defaultStorageAccountId': ?defaultStorageAccountId,
      'keyVaultId': ?keyVaultId,
      'location': ?location,
      'name': ?name,
      'premiumDataDiskStorageAccountId': ?premiumDataDiskStorageAccountId,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'uniqueIdentifier': ?uniqueIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactsStorageAccountId: pulumi.decodeOptionalInput(
        map['artifactsStorageAccountId'],
        pulumi.decodeString,
      ),
      defaultPremiumStorageAccountId: pulumi.decodeOptionalInput(
        map['defaultPremiumStorageAccountId'],
        pulumi.decodeString,
      ),
      defaultStorageAccountId: pulumi.decodeOptionalInput(
        map['defaultStorageAccountId'],
        pulumi.decodeString,
      ),
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      premiumDataDiskStorageAccountId: pulumi.decodeOptionalInput(
        map['premiumDataDiskStorageAccountId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uniqueIdentifier: pulumi.decodeOptionalInput(
        map['uniqueIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
