import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_exclusion_properties.dart';
import 'existing_recovery_services_vault.dart';
import 'new_recovery_services_vault.dart';
import 'vmbackup_policy_properties.dart';

/// Defines the VM Backup data for a virtual instance for SAP.
class const VMBackupData({
  /// Defines the policy properties for virtual machine backup.
  required final pulumi.Input<VMBackupPolicyProperties> backupPolicy,

  /// The type of backup, VM, SQL or HANA.
  /// Expected value is 'VM'.
  required final pulumi.Input<String> backupType,

  /// Defines the disk exclusion properties for virtual machine backup.
  final pulumi.Input<DiskExclusionProperties?>? diskExclusionProperties,

  /// The properties of the recovery services vault used for backup.
  required final pulumi.Input<dynamic> recoveryServicesVault,
}) {
  /// Typed view of [recoveryServicesVault].
  pulumi.Output<VMBackupDataRecoveryServicesVaultUnion>
  get recoveryServicesVaultValue =>
      pulumi.decodeUnionInput<VMBackupDataRecoveryServicesVaultUnion>(
        recoveryServicesVault,
        VMBackupDataRecoveryServicesVaultUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicy':
          pulumi.Input.mapInputValue<
            VMBackupPolicyProperties,
            Map<String, dynamic>
          >(backupPolicy, (value) => value.toMap()),
      'backupType': backupType,
      'diskExclusionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DiskExclusionProperties,
            Map<String, dynamic>
          >(diskExclusionProperties, (value) => value.toMap()),
      'recoveryServicesVault': recoveryServicesVault,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicy: pulumi.decodeObjectInput(
        map['backupPolicy'],
        VMBackupPolicyProperties.fromMap,
      ),
      backupType: pulumi.decodeInput(map['backupType'], pulumi.decodeString),
      diskExclusionProperties: pulumi.decodeOptionalObjectInput(
        map['diskExclusionProperties'],
        DiskExclusionProperties.fromMap,
      ),
      recoveryServicesVault: pulumi.decodeInput(
        map['recoveryServicesVault'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'vaultType' wire property.
sealed class VMBackupDataRecoveryServicesVaultUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    VMBackupDataRecoveryServicesVaultUnion item => item,
    ExistingRecoveryServicesVault item =>
      VMBackupDataRecoveryServicesVaultUnionAsExistingRecoveryServicesVault(
        item,
      ),
    NewRecoveryServicesVault item =>
      VMBackupDataRecoveryServicesVaultUnionAsNewRecoveryServicesVault(item),
    Map map => pulumi.decodeObject(
      map,
      VMBackupDataRecoveryServicesVaultUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid VMBackupDataRecoveryServicesVaultUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['vaultType']) {
    'Existing' =>
      VMBackupDataRecoveryServicesVaultUnionAsExistingRecoveryServicesVault(
        ExistingRecoveryServicesVault.fromMap(map),
      ),
    'New' => VMBackupDataRecoveryServicesVaultUnionAsNewRecoveryServicesVault(
      NewRecoveryServicesVault.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown VMBackupDataRecoveryServicesVaultUnion discriminator',
    ),
  };
}

final class const VMBackupDataRecoveryServicesVaultUnionAsExistingRecoveryServicesVault(
  final ExistingRecoveryServicesVault value,
) extends VMBackupDataRecoveryServicesVaultUnion {
  @override
  Map<String, dynamic> toMap() => {'vaultType': 'Existing', ...value.toMap()};
}

final class const VMBackupDataRecoveryServicesVaultUnionAsNewRecoveryServicesVault(
  final NewRecoveryServicesVault value,
) extends VMBackupDataRecoveryServicesVaultUnion {
  @override
  Map<String, dynamic> toMap() => {'vaultType': 'New', ...value.toMap()};
}
