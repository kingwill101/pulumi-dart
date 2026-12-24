import 'package:pulumi/pulumi.dart' as pulumi;

import 'dbbackup_policy_properties.dart';
import 'existing_recovery_services_vault.dart';
import 'new_recovery_services_vault.dart';

/// Defines the SQL Backup data for a virtual instance for SAP.
class const SqlBackupData({
  /// Defines the policy properties for database backup.
  required final pulumi.Input<DBBackupPolicyProperties> backupPolicy,

  /// The type of backup, VM, SQL or HANA.
  /// Expected value is 'SQL'.
  required final pulumi.Input<String> backupType,

  /// The properties of the recovery services vault used for backup.
  required final pulumi.Input<dynamic> recoveryServicesVault,
}) {
  /// Typed view of [recoveryServicesVault].
  pulumi.Output<SqlBackupDataRecoveryServicesVaultUnion>
  get recoveryServicesVaultValue =>
      pulumi.decodeUnionInput<SqlBackupDataRecoveryServicesVaultUnion>(
        recoveryServicesVault,
        SqlBackupDataRecoveryServicesVaultUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicy':
          pulumi.Input.mapInputValue<
            DBBackupPolicyProperties,
            Map<String, dynamic>
          >(backupPolicy, (value) => value.toMap()),
      'backupType': backupType,
      'recoveryServicesVault': recoveryServicesVault,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicy: pulumi.decodeObjectInput(
        map['backupPolicy'],
        DBBackupPolicyProperties.fromMap,
      ),
      backupType: pulumi.decodeInput(map['backupType'], pulumi.decodeString),
      recoveryServicesVault: pulumi.decodeInput(
        map['recoveryServicesVault'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'vaultType' wire property.
sealed class SqlBackupDataRecoveryServicesVaultUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SqlBackupDataRecoveryServicesVaultUnion item => item,
    ExistingRecoveryServicesVault item =>
      SqlBackupDataRecoveryServicesVaultUnionAsExistingRecoveryServicesVault(
        item,
      ),
    NewRecoveryServicesVault item =>
      SqlBackupDataRecoveryServicesVaultUnionAsNewRecoveryServicesVault(item),
    Map map => pulumi.decodeObject(
      map,
      SqlBackupDataRecoveryServicesVaultUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SqlBackupDataRecoveryServicesVaultUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['vaultType']) {
    'Existing' =>
      SqlBackupDataRecoveryServicesVaultUnionAsExistingRecoveryServicesVault(
        ExistingRecoveryServicesVault.fromMap(map),
      ),
    'New' => SqlBackupDataRecoveryServicesVaultUnionAsNewRecoveryServicesVault(
      NewRecoveryServicesVault.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown SqlBackupDataRecoveryServicesVaultUnion discriminator',
    ),
  };
}

final class const SqlBackupDataRecoveryServicesVaultUnionAsExistingRecoveryServicesVault(
  final ExistingRecoveryServicesVault value,
) extends SqlBackupDataRecoveryServicesVaultUnion {
  @override
  Map<String, dynamic> toMap() => {'vaultType': 'Existing', ...value.toMap()};
}

final class const SqlBackupDataRecoveryServicesVaultUnionAsNewRecoveryServicesVault(
  final NewRecoveryServicesVault value,
) extends SqlBackupDataRecoveryServicesVaultUnion {
  @override
  Map<String, dynamic> toMap() => {'vaultType': 'New', ...value.toMap()};
}
