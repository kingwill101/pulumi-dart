// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_system_encryption_key.dart';
import 'file_system_hsm_setting.dart';
import 'file_system_identity.dart';
import 'file_system_maintenance_window.dart';
import 'file_system_root_squash.dart';

/// {@template pulumi_managedlustre_file_system_file_system_args_doc}
/// The set of arguments for FileSystem.
/// {@endtemplate}
/// {@macro pulumi_managedlustre_file_system_file_system_args_doc}
class const FileSystemArgs({
  /// An `encryptionKey` block as defined below.
  ///
  /// &gt; **Note:** Removing `encryptionKey` forces a new resource to be created.
  final pulumi.Input<FileSystemEncryptionKey?>? encryptionKey,

  /// A `hsmSetting` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<FileSystemHsmSetting?>? hsmSetting,

  /// An `identity` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<FileSystemIdentity?>? identity,

  /// The Azure Region where the Azure Managed Lustre File System should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `maintenanceWindow` block as defined below.
  required final pulumi.Input<FileSystemMaintenanceWindow> maintenanceWindow,

  /// The name which should be used for this Azure Managed Lustre File System. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Azure Managed Lustre File System should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A `rootSquash` block as defined below.
  final pulumi.Input<FileSystemRootSquash?>? rootSquash,

  /// The SKU name for the Azure Managed Lustre File System. Possible values are `AMLFS-Durable-Premium-40`, `AMLFS-Durable-Premium-125`, `AMLFS-Durable-Premium-250` and `AMLFS-Durable-Premium-500`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> skuName,

  /// The size of the Azure Managed Lustre File System in TiB. The valid values for this field are dependant on which `skuName` has been defined in the configuration file. For more information on the valid values for this field please see the [product documentation](https://learn.microsoft.com/azure/azure-managed-lustre/create-file-system-resource-manager#file-system-type-and-size-options). Changing this forces a new resource to be created.
  required final pulumi.Input<int> storageCapacityInTb,

  /// The resource ID of the Subnet that is used for managing the Azure Managed Lustre file system and for client-facing operations. This subnet should have at least a /24 subnet mask within the Virtual Network's address space. Changing this forces a new resource to be created.
  required final pulumi.Input<String> subnetId,

  /// A mapping of tags which should be assigned to the Azure Managed Lustre File System.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A list of availability zones for the Azure Managed Lustre File System. Changing this forces a new resource to be created.
  required final pulumi.Input<List<String>> zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            FileSystemEncryptionKey,
            Map<String, dynamic>
          >(encryptionKey, (value) => value.toMap()),
      'hsmSetting':
          ?pulumi.Input.mapOptionalInputValue<
            FileSystemHsmSetting,
            Map<String, dynamic>
          >(hsmSetting, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            FileSystemIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'maintenanceWindow':
          pulumi.Input.mapInputValue<
            FileSystemMaintenanceWindow,
            Map<String, dynamic>
          >(maintenanceWindow, (value) => value.toMap()),
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'rootSquash':
          ?pulumi.Input.mapOptionalInputValue<
            FileSystemRootSquash,
            Map<String, dynamic>
          >(rootSquash, (value) => value.toMap()),
      'skuName': skuName,
      'storageCapacityInTb': storageCapacityInTb,
      'subnetId': subnetId,
      'tags': ?tags,
      'zones': zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionKey: pulumi.decodeOptionalObjectInput(
        map['encryptionKey'],
        FileSystemEncryptionKey.fromMap,
      ),
      hsmSetting: pulumi.decodeOptionalObjectInput(
        map['hsmSetting'],
        FileSystemHsmSetting.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        FileSystemIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maintenanceWindow: pulumi.decodeObjectInput(
        map['maintenanceWindow'],
        FileSystemMaintenanceWindow.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      rootSquash: pulumi.decodeOptionalObjectInput(
        map['rootSquash'],
        FileSystemRootSquash.fromMap,
      ),
      skuName: pulumi.decodeInput(map['skuName'], pulumi.decodeString),
      storageCapacityInTb: pulumi.decodeInput(
        map['storageCapacityInTb'],
        pulumi.decodeInt,
      ),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      zones: pulumi.decodeInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
