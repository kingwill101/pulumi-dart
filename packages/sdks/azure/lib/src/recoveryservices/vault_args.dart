// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vault_encryption.dart';
import 'vault_identity.dart';
import 'vault_monitoring.dart';

/// {@template pulumi_recoveryservices_vault_vault_args_doc}
/// The set of arguments for Vault.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_vault_vault_args_doc}
class const VaultArgs({
  /// Whether to enable the Classic experience for VMware replication. If set to `false` VMware machines will be protected using the new stateless ASR replication appliance. Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? classicVmwareReplicationEnabled,

  /// Is cross region restore enabled for this Vault? Only can be `true`, when `storageModeType` is `GeoRedundant`. Defaults to `false`.
  ///
  /// &gt; **Note:** Once `crossRegionRestoreEnabled` is set to `true`, changing it back to `false` forces a new Recovery Service Vault to be created.
  final pulumi.Input<bool?>? crossRegionRestoreEnabled,

  /// An `encryption` block as defined below. Required with `identity`.
  ///
  /// &gt; **Note:** Once Encryption with your own key has been Enabled it's not possible to Disable it.
  final pulumi.Input<VaultEncryption?>? encryption,

  /// An `identity` block as defined below.
  final pulumi.Input<VaultIdentity?>? identity,

  /// Immutability Settings of vault, possible values include: `Locked`, `Unlocked` and `Disabled`.
  ///
  /// &gt; **Note:** Once `immutability` is set to `Locked`, changing it to other values forces a new Recovery Services Vault to be created.
  final pulumi.Input<String?>? immutability,

  /// Specifies the supported Azure location where the resource exists. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// A `monitoring` block as defined below.
  final pulumi.Input<VaultMonitoring?>? monitoring,

  /// Specifies the name of the Recovery Services Vault. Recovery Service Vault name must be 2 - 50 characters long, start with a letter, contain only letters, numbers and hyphens. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Is it enabled to access the vault from public networks. Defaults to `true`.
  final pulumi.Input<bool?>? publicNetworkAccessEnabled,

  /// The name of the resource group in which to create the Recovery Services Vault. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Sets the vault's SKU. Possible values include: `Standard`, `RS0`.
  required final pulumi.Input<String> sku,
  final pulumi.Input<bool?>? softDeleteEnabled,

  /// The storage type of the Recovery Services Vault. Possible values are `GeoRedundant`, `LocallyRedundant` and `ZoneRedundant`. Defaults to `GeoRedundant`.
  final pulumi.Input<String?>? storageModeType,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classicVmwareReplicationEnabled': ?classicVmwareReplicationEnabled,
      'crossRegionRestoreEnabled': ?crossRegionRestoreEnabled,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            VaultEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            VaultIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'immutability': ?immutability,
      'location': ?location,
      'monitoring':
          ?pulumi.Input.mapOptionalInputValue<
            VaultMonitoring,
            Map<String, dynamic>
          >(monitoring, (value) => value.toMap()),
      'name': ?name,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'resourceGroupName': resourceGroupName,
      'sku': sku,
      'softDeleteEnabled': ?softDeleteEnabled,
      'storageModeType': ?storageModeType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classicVmwareReplicationEnabled: pulumi.decodeOptionalInput(
        map['classicVmwareReplicationEnabled'],
        pulumi.decodeBool,
      ),
      crossRegionRestoreEnabled: pulumi.decodeOptionalInput(
        map['crossRegionRestoreEnabled'],
        pulumi.decodeBool,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        VaultEncryption.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        VaultIdentity.fromMap,
      ),
      immutability: pulumi.decodeOptionalInput(
        map['immutability'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      monitoring: pulumi.decodeOptionalObjectInput(
        map['monitoring'],
        VaultMonitoring.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      publicNetworkAccessEnabled: pulumi.decodeOptionalInput(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeInput(map['sku'], pulumi.decodeString),
      softDeleteEnabled: pulumi.decodeOptionalInput(
        map['softDeleteEnabled'],
        pulumi.decodeBool,
      ),
      storageModeType: pulumi.decodeOptionalInput(
        map['storageModeType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
