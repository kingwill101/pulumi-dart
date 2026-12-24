// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aml_filesystem_encryption_settings.dart';
import 'aml_filesystem_hsm.dart';
import 'aml_filesystem_identity.dart';
import 'aml_filesystem_maintenance_window.dart';
import 'aml_filesystem_root_squash_settings.dart';
import 'sku_name.dart';

/// {@template pulumi_storagecache_aml_filesystem_args_doc}
/// The set of arguments for AmlFilesystem.
/// {@endtemplate}
/// {@macro pulumi_storagecache_aml_filesystem_args_doc}
class const AmlFilesystemArgs({
  /// Name for the AML file system. Allows alphanumerics, underscores, and hyphens. Start and end with alphanumeric.
  final pulumi.Input<String?>? amlFilesystemName,

  /// Specifies encryption settings of the AML file system.
  final pulumi.Input<AmlFilesystemEncryptionSettings?>? encryptionSettings,

  /// Subnet used for managing the AML file system and for client-facing operations. This subnet should have at least a /24 subnet mask within the VNET's address space.
  required final pulumi.Input<String> filesystemSubnet,

  /// Hydration and archive settings and status
  final pulumi.Input<AmlFilesystemHsm?>? hsm,

  /// The managed identity used by the AML file system, if configured.
  final pulumi.Input<AmlFilesystemIdentity?>? identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Start time of a 30-minute weekly maintenance window.
  required final pulumi.Input<AmlFilesystemMaintenanceWindow> maintenanceWindow,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies root squash settings of the AML file system.
  final pulumi.Input<AmlFilesystemRootSquashSettings?>? rootSquashSettings,

  /// SKU for the resource.
  final pulumi.Input<SkuName?>? sku,

  /// The size of the AML file system, in TiB. This might be rounded up.
  required final pulumi.Input<double> storageCapacityTiB,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Availability zones for resources. This field should only contain a single element in the array.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amlFilesystemName': ?amlFilesystemName,
      'encryptionSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AmlFilesystemEncryptionSettings,
            Map<String, dynamic>
          >(encryptionSettings, (value) => value.toMap()),
      'filesystemSubnet': filesystemSubnet,
      'hsm':
          ?pulumi.Input.mapOptionalInputValue<
            AmlFilesystemHsm,
            Map<String, dynamic>
          >(hsm, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            AmlFilesystemIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'maintenanceWindow':
          pulumi.Input.mapInputValue<
            AmlFilesystemMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'rootSquashSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AmlFilesystemRootSquashSettings,
            Map<String, dynamic>
          >(rootSquashSettings, (value) => value.toMap()),
      'sku': ?pulumi.Input.mapOptionalInputValue<SkuName, Map<String, dynamic>>(
        sku,
        (value) => value.toMap(),
      ),
      'storageCapacityTiB': storageCapacityTiB,
      'tags': ?tags,
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amlFilesystemName: pulumi.decodeOptionalInput(
        map['amlFilesystemName'],
        pulumi.decodeString,
      ),
      encryptionSettings: pulumi.decodeOptionalObjectInput(
        map['encryptionSettings'],
        AmlFilesystemEncryptionSettings.fromMap,
      ),
      filesystemSubnet: pulumi.decodeInput(
        map['filesystemSubnet'],
        pulumi.decodeString,
      ),
      hsm: pulumi.decodeOptionalObjectInput(
        map['hsm'],
        AmlFilesystemHsm.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        AmlFilesystemIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeObjectInput(
        map['maintenanceWindow'],
        AmlFilesystemMaintenanceWindow.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rootSquashSettings: pulumi.decodeOptionalObjectInput(
        map['rootSquashSettings'],
        AmlFilesystemRootSquashSettings.fromMap,
      ),
      sku: pulumi.decodeOptionalObjectInput(map['sku'], SkuName.fromMap),
      storageCapacityTiB: pulumi.decodeInput(
        map['storageCapacityTiB'],
        pulumi.decodeNumber,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
