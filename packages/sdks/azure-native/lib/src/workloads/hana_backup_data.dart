import 'package:pulumi/pulumi.dart' as pulumi;

import 'dbbackup_policy_properties.dart';
import 'existing_recovery_services_vault.dart';
import 'new_recovery_services_vault.dart';
import 'sslconfiguration.dart';

/// Defines the HANA Backup data for a virtual instance for SAP.
class const HanaBackupData({
  /// Defines the policy properties for database backup.
  required final pulumi.Input<DBBackupPolicyProperties> backupPolicy,

  /// The type of backup, VM, SQL or HANA.
  /// Expected value is 'HANA'.
  required final pulumi.Input<String> backupType,

  /// Defines the policy properties for database backup.
  final pulumi.Input<DBBackupPolicyProperties?>? dbInstanceSnapshotBackupPolicy,

  /// Name of the HANA Database User Store Key.
  required final pulumi.Input<String> hdbuserstoreKeyName,

  /// Gets or sets the database instance number.
  final pulumi.Input<String?>? instanceNumber,

  /// The properties of the recovery services vault used for backup.
  required final pulumi.Input<dynamic> recoveryServicesVault,

  /// Path of the SSL key store.
  final pulumi.Input<SSLConfiguration?>? sslConfiguration,
}) {
  /// Typed view of [recoveryServicesVault].
  pulumi.Output<HanaBackupDataRecoveryServicesVaultUnion>
  get recoveryServicesVaultValue =>
      pulumi.decodeUnionInput<HanaBackupDataRecoveryServicesVaultUnion>(
        recoveryServicesVault,
        HanaBackupDataRecoveryServicesVaultUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicy':
          pulumi.Input.mapInputValue<
            DBBackupPolicyProperties,
            Map<String, dynamic>
          >(backupPolicy, (value) => value.toMap()),
      'backupType': backupType,
      'dbInstanceSnapshotBackupPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DBBackupPolicyProperties,
            Map<String, dynamic>
          >(dbInstanceSnapshotBackupPolicy, (value) => value.toMap()),
      'hdbuserstoreKeyName': hdbuserstoreKeyName,
      'instanceNumber': ?instanceNumber,
      'recoveryServicesVault': recoveryServicesVault,
      'sslConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SSLConfiguration,
            Map<String, dynamic>
          >(sslConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicy: pulumi.decodeObjectInput(
        map['backupPolicy'],
        DBBackupPolicyProperties.fromMap,
      ),
      backupType: pulumi.decodeInput(map['backupType'], pulumi.decodeString),
      dbInstanceSnapshotBackupPolicy: pulumi.decodeOptionalObjectInput(
        map['dbInstanceSnapshotBackupPolicy'],
        DBBackupPolicyProperties.fromMap,
      ),
      hdbuserstoreKeyName: pulumi.decodeInput(
        map['hdbuserstoreKeyName'],
        pulumi.decodeString,
      ),
      instanceNumber: pulumi.decodeOptionalInput(
        map['instanceNumber'],
        pulumi.decodeString,
      ),
      recoveryServicesVault: pulumi.decodeInput(
        map['recoveryServicesVault'],
        (value) => value,
      ),
      sslConfiguration: pulumi.decodeOptionalObjectInput(
        map['sslConfiguration'],
        SSLConfiguration.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'vaultType' wire property.
sealed class HanaBackupDataRecoveryServicesVaultUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    HanaBackupDataRecoveryServicesVaultUnion item => item,
    ExistingRecoveryServicesVault item =>
      HanaBackupDataRecoveryServicesVaultUnionAsExistingRecoveryServicesVault(
        item,
      ),
    NewRecoveryServicesVault item =>
      HanaBackupDataRecoveryServicesVaultUnionAsNewRecoveryServicesVault(item),
    Map map => pulumi.decodeObject(
      map,
      HanaBackupDataRecoveryServicesVaultUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid HanaBackupDataRecoveryServicesVaultUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['vaultType']) {
    'Existing' =>
      HanaBackupDataRecoveryServicesVaultUnionAsExistingRecoveryServicesVault(
        ExistingRecoveryServicesVault.fromMap(map),
      ),
    'New' => HanaBackupDataRecoveryServicesVaultUnionAsNewRecoveryServicesVault(
      NewRecoveryServicesVault.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown HanaBackupDataRecoveryServicesVaultUnion discriminator',
    ),
  };
}

final class const HanaBackupDataRecoveryServicesVaultUnionAsExistingRecoveryServicesVault(
  final ExistingRecoveryServicesVault value,
) extends HanaBackupDataRecoveryServicesVaultUnion {
  @override
  Map<String, dynamic> toMap() => {'vaultType': 'Existing', ...value.toMap()};
}

final class const HanaBackupDataRecoveryServicesVaultUnionAsNewRecoveryServicesVault(
  final NewRecoveryServicesVault value,
) extends HanaBackupDataRecoveryServicesVaultUnion {
  @override
  Map<String, dynamic> toMap() => {'vaultType': 'New', ...value.toMap()};
}
