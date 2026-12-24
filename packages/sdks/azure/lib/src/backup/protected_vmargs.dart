// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_backup_protected_vm_protected_vmargs_doc}
/// The set of arguments for ProtectedVM.
/// {@endtemplate}
/// {@macro pulumi_backup_protected_vm_protected_vmargs_doc}
class const ProtectedVMArgs({
  /// Specifies the ID of the backup policy to use.
  ///
  /// &gt; **Note:** `backupPolicyId` is required during initial creation of this resource.
  ///
  /// &gt; **Note:** When `protectionState` is set to `BackupsSuspended` or `ProtectionStopped`, the Azure API may not return `backupPolicyId`. To avoid a perpetual diff, use Terraform's ignoreChanges argument.
  final pulumi.Input<String?>? backupPolicyId,

  /// A list of Disks' Logical Unit Numbers (LUN) to be excluded for VM Protection.
  final pulumi.Input<List<int>?>? excludeDiskLuns,

  /// A list of Disks' Logical Unit Numbers (LUN) to be included for VM Protection.
  final pulumi.Input<List<int>?>? includeDiskLuns,

  /// Specifies Protection state of the backup. Possible values are `Protected`, `BackupsSuspended`, and `ProtectionStopped`.
  ///
  /// &gt; **Note:** `protectionState` cannot be set to `BackupsSuspended` unless the `azure.recoveryservices.Vault` has `immutability` set to `Unlocked` or `Locked`.
  final pulumi.Input<String?>? protectionState,

  /// Specifies the name of the Recovery Services Vault to use. Changing this forces a new resource to be created.
  required final pulumi.Input<String> recoveryVaultName,

  /// Specifies the name of the Resource Group **associated with** the Recovery Services Vault to use. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the ID of the virtual machine to back up. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** After creation, the `sourceVmId` property can be removed without forcing a new resource to be created; however, setting it to a different ID will create a new resource. This allows the source virtual machine to be deleted without having to remove the backup.
  final pulumi.Input<String?>? sourceVmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicyId': ?backupPolicyId,
      'excludeDiskLuns': ?excludeDiskLuns,
      'includeDiskLuns': ?includeDiskLuns,
      'protectionState': ?protectionState,
      'recoveryVaultName': recoveryVaultName,
      'resourceGroupName': resourceGroupName,
      'sourceVmId': ?sourceVmId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicyId: pulumi.decodeOptionalInput(
        map['backupPolicyId'],
        pulumi.decodeString,
      ),
      excludeDiskLuns: pulumi.decodeOptionalInput(
        map['excludeDiskLuns'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      includeDiskLuns: pulumi.decodeOptionalInput(
        map['includeDiskLuns'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      protectionState: pulumi.decodeOptionalInput(
        map['protectionState'],
        pulumi.decodeString,
      ),
      recoveryVaultName: pulumi.decodeInput(
        map['recoveryVaultName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sourceVmId: pulumi.decodeOptionalInput(
        map['sourceVmId'],
        pulumi.decodeString,
      ),
    );
  }
}
