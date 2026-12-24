import 'package:pulumi/pulumi.dart' as pulumi;

import 'dbbackup_policy_properties_response.dart';
import 'existing_recovery_services_vault_response.dart';
import 'new_recovery_services_vault_response.dart';

/// Defines the SQL Backup data for a virtual instance for SAP.
class const SqlBackupDataResponse({
  /// Defines the policy properties for database backup.
  required final pulumi.Input<DBBackupPolicyPropertiesResponse> backupPolicy,

  /// The type of backup, VM, SQL or HANA.
  /// Expected value is 'SQL'.
  required final pulumi.Input<String> backupType,

  /// The properties of the recovery services vault used for backup.
  required final pulumi.Input<dynamic> recoveryServicesVault,
}) {
  /// Typed view of [recoveryServicesVault].
  pulumi.Output<SqlBackupDataResponseRecoveryServicesVaultUnion>
  get recoveryServicesVaultValue =>
      pulumi.decodeUnionInput<SqlBackupDataResponseRecoveryServicesVaultUnion>(
        recoveryServicesVault,
        SqlBackupDataResponseRecoveryServicesVaultUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicy':
          pulumi.Input.mapInputValue<
            DBBackupPolicyPropertiesResponse,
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
        DBBackupPolicyPropertiesResponse.fromMap,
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
sealed class SqlBackupDataResponseRecoveryServicesVaultUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    SqlBackupDataResponseRecoveryServicesVaultUnion item => item,
    ExistingRecoveryServicesVaultResponse item =>
      SqlBackupDataResponseRecoveryServicesVaultUnionAsExistingRecoveryServicesVaultResponse(
        item,
      ),
    NewRecoveryServicesVaultResponse item =>
      SqlBackupDataResponseRecoveryServicesVaultUnionAsNewRecoveryServicesVaultResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      SqlBackupDataResponseRecoveryServicesVaultUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid SqlBackupDataResponseRecoveryServicesVaultUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['vaultType']) {
    'Existing' =>
      SqlBackupDataResponseRecoveryServicesVaultUnionAsExistingRecoveryServicesVaultResponse(
        ExistingRecoveryServicesVaultResponse.fromMap(map),
      ),
    'New' =>
      SqlBackupDataResponseRecoveryServicesVaultUnionAsNewRecoveryServicesVaultResponse(
        NewRecoveryServicesVaultResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown SqlBackupDataResponseRecoveryServicesVaultUnion discriminator',
    ),
  };
}

final class const SqlBackupDataResponseRecoveryServicesVaultUnionAsExistingRecoveryServicesVaultResponse(
  final ExistingRecoveryServicesVaultResponse value,
) extends SqlBackupDataResponseRecoveryServicesVaultUnion {
  @override
  Map<String, dynamic> toMap() => {'vaultType': 'Existing', ...value.toMap()};
}

final class const SqlBackupDataResponseRecoveryServicesVaultUnionAsNewRecoveryServicesVaultResponse(
  final NewRecoveryServicesVaultResponse value,
) extends SqlBackupDataResponseRecoveryServicesVaultUnion {
  @override
  Map<String, dynamic> toMap() => {'vaultType': 'New', ...value.toMap()};
}
