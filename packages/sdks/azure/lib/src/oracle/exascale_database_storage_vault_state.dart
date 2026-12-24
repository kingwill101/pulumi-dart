// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'exascale_database_storage_vault_high_capacity_database_storage.dart';

/// Input properties used for looking up and filtering ExascaleDatabaseStorageVault resources.
class const ExascaleDatabaseStorageVaultState({
  /// The size of additional Flash Cache in percentage of High Capacity database storage. Changing this forces a new Exadata Database Storage Vault to be created.
  final pulumi.Input<int?>? additionalFlashCachePercentage,

  /// Exadata Database Storage Vault description. Changing this forces a new Exadata Database Storage Vault to be created.
  final pulumi.Input<String?>? description,

  /// The user-friendly name for the Exadata Database Storage Vault resource. The name does not need to be unique. Changing this forces a new Exadata Database Storage Vault to be created.
  final pulumi.Input<String?>? displayName,

  /// A `highCapacityDatabaseStorage` block as defined below. Changing this forces a new Exadata Database Storage Vault to be created.
  final pulumi.Input<ExascaleDatabaseStorageVaultHighCapacityDatabaseStorage?>?
  highCapacityDatabaseStorage,

  /// The Azure Region where the Exadata Database Storage Vault should exist. Changing this forces a new Exadata Database Storage Vault to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Exadata Database Storage Vault. Changing this forces a new Exadata Database Storage Vault to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Exadata Database Storage Vault should exist. Changing this forces a new Exadata Database Storage Vault to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// A mapping of tags which should be assigned to the Exadata Database Storage Vault.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The time zone that you want to use for the Exadata Database Storage Vault. Changing this forces a new Exadata Database Storage Vault to be created. For details, see [Time Zones](https://docs.oracle.com/en/cloud/paas/base-database/time-zone/).
  final pulumi.Input<String?>? timeZone,

  /// Exadata Database Storage Vault zones. Changing this forces a new Exadata Database Storage Vault to be created.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalFlashCachePercentage': ?additionalFlashCachePercentage,
      'description': ?description,
      'displayName': ?displayName,
      'highCapacityDatabaseStorage':
          ?pulumi.Input.mapOptionalInputValue<
            ExascaleDatabaseStorageVaultHighCapacityDatabaseStorage,
            Map<String, dynamic>
          >(highCapacityDatabaseStorage, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'timeZone': ?timeZone,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalFlashCachePercentage: pulumi.decodeOptionalInput(
        map['additionalFlashCachePercentage'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      highCapacityDatabaseStorage: pulumi.decodeOptionalObjectInput(
        map['highCapacityDatabaseStorage'],
        ExascaleDatabaseStorageVaultHighCapacityDatabaseStorage.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
