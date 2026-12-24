// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_instance.dart';

/// {@template pulumi_dataprotection_backup_instance_args_doc}
/// The set of arguments for BackupInstance.
/// {@endtemplate}
/// {@macro pulumi_dataprotection_backup_instance_args_doc}
class const BackupInstanceArgs({
  /// The name of the backup instance.
  final pulumi.Input<String?>? backupInstanceName,

  /// BackupInstanceResource properties
  final pulumi.Input<BackupInstance?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Proxy Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the backup vault.
  required final pulumi.Input<String> vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupInstanceName': ?backupInstanceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            BackupInstance,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupInstanceName: pulumi.decodeOptionalInput(
        map['backupInstanceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        BackupInstance.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}
