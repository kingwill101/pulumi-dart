// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_exascale_database_storage_vault_high_capacity_database_storage.dart';

/// Result data returned by getExascaleDatabaseStorageVault.
class const GetExascaleDatabaseStorageVaultResult({
  /// The size of additional Flash Cache in percentage of High Capacity database storage.
  final int? additionalFlashCachePercentage,

  /// Exadata Database Storage Vault description.
  final String? description,

  /// The user-friendly name for the Exadata Database Storage Vault.
  final String? displayName,

  /// A `highCapacityDatabaseStorage` block as defined below.
  final List<GetExascaleDatabaseStorageVaultHighCapacityDatabaseStorage>?
  highCapacityDatabaseStorages,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Additional information about the current lifecycle state.
  final String? lifecycleDetails,

  /// Exadata Database Storage Vault lifecycle state enum.
  final String? lifecycleState,

  /// The Azure Region where the Exadata Database Storage Vault exists.
  final String? location,
  final String? name,

  /// The URL of the resource in the OCI console.
  final String? ociUrl,

  /// The [OCID](https://docs.oracle.com/en-us/iaas/Content/General/Concepts/identifiers.htm) of the Exadata Database Storage Vault.
  final String? ocid,
  final String? resourceGroupName,

  /// The time zone of the Exadata Database Storage Vault.
  final String? timeZone,

  /// The number of Exadata virtual machine clusters used the Exadata Database Storage Vault.
  final int? virtualMachineClusterCount,

  /// The Exadata Database Storage Vault Azure zones.
  final List<String>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalFlashCachePercentage': ?additionalFlashCachePercentage,
      'description': ?description,
      'displayName': ?displayName,
      'highCapacityDatabaseStorages': ?switch (highCapacityDatabaseStorages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetExascaleDatabaseStorageVaultHighCapacityDatabaseStorage,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'lifecycleDetails': ?lifecycleDetails,
      'lifecycleState': ?lifecycleState,
      'location': ?location,
      'name': ?name,
      'ociUrl': ?ociUrl,
      'ocid': ?ocid,
      'resourceGroupName': ?resourceGroupName,
      'timeZone': ?timeZone,
      'virtualMachineClusterCount': ?virtualMachineClusterCount,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalFlashCachePercentage: pulumi.decodeOptional(
        map['additionalFlashCachePercentage'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      highCapacityDatabaseStorages: pulumi.decodeOptional(
        map['highCapacityDatabaseStorages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetExascaleDatabaseStorageVaultHighCapacityDatabaseStorage.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lifecycleDetails: pulumi.decodeOptional(
        map['lifecycleDetails'],
        pulumi.decodeString,
      ),
      lifecycleState: pulumi.decodeOptional(
        map['lifecycleState'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ociUrl: pulumi.decodeOptional(map['ociUrl'], pulumi.decodeString),
      ocid: pulumi.decodeOptional(map['ocid'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      timeZone: pulumi.decodeOptional(map['timeZone'], pulumi.decodeString),
      virtualMachineClusterCount: pulumi.decodeOptional(
        map['virtualMachineClusterCount'],
        pulumi.decodeInt,
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
