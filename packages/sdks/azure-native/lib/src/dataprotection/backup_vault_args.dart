// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_vault.dart';
import 'dpp_identity_details.dart';

/// {@template pulumi_dataprotection_backup_vault_args_doc}
/// The set of arguments for BackupVault.
/// {@endtemplate}
/// {@macro pulumi_dataprotection_backup_vault_args_doc}
class const BackupVaultArgs({
  /// Optional ETag.
  final pulumi.Input<String?>? eTag,

  /// Input Managed Identity Details
  final pulumi.Input<DppIdentityDetails?>? identity,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// BackupVaultResource properties
  required final pulumi.Input<BackupVault> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the backup vault.
  final pulumi.Input<String?>? vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': ?eTag,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            DppIdentityDetails,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'properties':
          pulumi.Input.mapInputValue<BackupVault, Map<String, dynamic>>(
            properties,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vaultName': ?vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        DppIdentityDetails.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        BackupVault.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vaultName: pulumi.decodeOptionalInput(
        map['vaultName'],
        pulumi.decodeString,
      ),
    );
  }
}
