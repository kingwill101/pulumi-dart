// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesNetapp({
  /// When enabled, backups will be deleted when the `azure.netapp.BackupVault` resource is destroyed
  final pulumi.Input<bool?>? deleteBackupsOnBackupVaultDestroy,

  /// When enabled, the volume will not be destroyed, safeguarding from severe data loss
  final pulumi.Input<bool?>? preventVolumeDestruction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleteBackupsOnBackupVaultDestroy': ?deleteBackupsOnBackupVaultDestroy,
      'preventVolumeDestruction': ?preventVolumeDestruction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleteBackupsOnBackupVaultDestroy: pulumi.decodeOptionalInput(
        map['deleteBackupsOnBackupVaultDestroy'],
        pulumi.decodeBool,
      ),
      preventVolumeDestruction: pulumi.decodeOptionalInput(
        map['preventVolumeDestruction'],
        pulumi.decodeBool,
      ),
    );
  }
}
