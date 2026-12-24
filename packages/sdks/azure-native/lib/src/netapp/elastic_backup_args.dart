// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_backup_properties.dart';

/// {@template pulumi_netapp_elastic_backup_args_doc}
/// The set of arguments for ElasticBackup.
/// {@endtemplate}
/// {@macro pulumi_netapp_elastic_backup_args_doc}
class const ElasticBackupArgs({
  /// The name of the ElasticAccount
  required final pulumi.Input<String> accountName,

  /// The name of the ElasticBackup
  final pulumi.Input<String?>? backupName,

  /// The name of the ElasticBackupVault
  required final pulumi.Input<String> backupVaultName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<ElasticBackupProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'backupName': ?backupName,
      'backupVaultName': backupVaultName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticBackupProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      backupName: pulumi.decodeOptionalInput(
        map['backupName'],
        pulumi.decodeString,
      ),
      backupVaultName: pulumi.decodeInput(
        map['backupVaultName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ElasticBackupProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
