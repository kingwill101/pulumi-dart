// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BackupInstanceDisk resources.
class const BackupInstanceDiskState({
  /// The ID of the Backup Policy.
  final pulumi.Input<String?>? backupPolicyId,

  /// The ID of the source Disk. Changing this forces a new Backup Instance Disk to be created.
  final pulumi.Input<String?>? diskId,

  /// The Azure Region where the Backup Instance Disk should exist. Changing this forces a new Backup Instance Disk to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Backup Instance Disk. Changing this forces a new Backup Instance Disk to be created.
  final pulumi.Input<String?>? name,

  /// The protection state of the Backup Instance Disk.
  final pulumi.Input<String?>? protectionState,

  /// The name of the Resource Group where snapshots are stored. Changing this forces a new Backup Instance Disk to be created.
  final pulumi.Input<String?>? snapshotResourceGroupName,

  /// The subscription ID of the Resource Group where snapshots are stored. The default value is the subscription ID of the Backup Vault. Changing this forces a new Backup Instance Disk to be created.
  final pulumi.Input<String?>? snapshotSubscriptionId,

  /// The ID of the Backup Vault within which the Backup Instance Disk should exist. Changing this forces a new Backup Instance Disk to be created.
  final pulumi.Input<String?>? vaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicyId': ?backupPolicyId,
      'diskId': ?diskId,
      'location': ?location,
      'name': ?name,
      'protectionState': ?protectionState,
      'snapshotResourceGroupName': ?snapshotResourceGroupName,
      'snapshotSubscriptionId': ?snapshotSubscriptionId,
      'vaultId': ?vaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicyId: pulumi.decodeOptionalInput(
        map['backupPolicyId'],
        pulumi.decodeString,
      ),
      diskId: pulumi.decodeOptionalInput(map['diskId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protectionState: pulumi.decodeOptionalInput(
        map['protectionState'],
        pulumi.decodeString,
      ),
      snapshotResourceGroupName: pulumi.decodeOptionalInput(
        map['snapshotResourceGroupName'],
        pulumi.decodeString,
      ),
      snapshotSubscriptionId: pulumi.decodeOptionalInput(
        map['snapshotSubscriptionId'],
        pulumi.decodeString,
      ),
      vaultId: pulumi.decodeOptionalInput(map['vaultId'], pulumi.decodeString),
    );
  }
}
