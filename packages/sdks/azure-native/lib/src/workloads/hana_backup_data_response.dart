import 'package:pulumi/pulumi.dart' as pulumi;

import 'dbbackup_policy_properties_response.dart';
import 'existing_recovery_services_vault_response.dart';
import 'new_recovery_services_vault_response.dart';
import 'sslconfiguration_response.dart';

/// Defines the HANA Backup data for a virtual instance for SAP.
class const HanaBackupDataResponse({
  /// Defines the policy properties for database backup.
  required final pulumi.Input<DBBackupPolicyPropertiesResponse> backupPolicy,

  /// The type of backup, VM, SQL or HANA.
  /// Expected value is 'HANA'.
  required final pulumi.Input<String> backupType,

  /// Defines the policy properties for database backup.
  final pulumi.Input<DBBackupPolicyPropertiesResponse?>?
  dbInstanceSnapshotBackupPolicy,

  /// Name of the HANA Database User Store Key.
  required final pulumi.Input<String> hdbuserstoreKeyName,

  /// Gets or sets the database instance number.
  final pulumi.Input<String?>? instanceNumber,

  /// The properties of the recovery services vault used for backup.
  required final pulumi.Input<dynamic> recoveryServicesVault,

  /// Path of the SSL key store.
  final pulumi.Input<SSLConfigurationResponse?>? sslConfiguration,
}) {
  /// Typed view of [recoveryServicesVault].
  pulumi.Output<HanaBackupDataResponseRecoveryServicesVaultUnion>
  get recoveryServicesVaultValue =>
      pulumi.decodeUnionInput<HanaBackupDataResponseRecoveryServicesVaultUnion>(
        recoveryServicesVault,
        HanaBackupDataResponseRecoveryServicesVaultUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicy':
          pulumi.Input.mapInputValue<
            DBBackupPolicyPropertiesResponse,
            Map<String, dynamic>
          >(backupPolicy, (value) => value.toMap()),
      'backupType': backupType,
      'dbInstanceSnapshotBackupPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DBBackupPolicyPropertiesResponse,
            Map<String, dynamic>
          >(dbInstanceSnapshotBackupPolicy, (value) => value.toMap()),
      'hdbuserstoreKeyName': hdbuserstoreKeyName,
      'instanceNumber': ?instanceNumber,
      'recoveryServicesVault': recoveryServicesVault,
      'sslConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SSLConfigurationResponse,
            Map<String, dynamic>
          >(sslConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicy: pulumi.decodeObjectInput(
        map['backupPolicy'],
        DBBackupPolicyPropertiesResponse.fromMap,
      ),
      backupType: pulumi.decodeInput(map['backupType'], pulumi.decodeString),
      dbInstanceSnapshotBackupPolicy: pulumi.decodeOptionalObjectInput(
        map['dbInstanceSnapshotBackupPolicy'],
        DBBackupPolicyPropertiesResponse.fromMap,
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
        SSLConfigurationResponse.fromMap,
      ),
    );
  }
}

/// Typed variants selected by the 'vaultType' wire property.
sealed class HanaBackupDataResponseRecoveryServicesVaultUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    HanaBackupDataResponseRecoveryServicesVaultUnion item => item,
    ExistingRecoveryServicesVaultResponse item =>
      HanaBackupDataResponseRecoveryServicesVaultUnionAsExistingRecoveryServicesVaultResponse(
        item,
      ),
    NewRecoveryServicesVaultResponse item =>
      HanaBackupDataResponseRecoveryServicesVaultUnionAsNewRecoveryServicesVaultResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      HanaBackupDataResponseRecoveryServicesVaultUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid HanaBackupDataResponseRecoveryServicesVaultUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['vaultType']) {
    'Existing' =>
      HanaBackupDataResponseRecoveryServicesVaultUnionAsExistingRecoveryServicesVaultResponse(
        ExistingRecoveryServicesVaultResponse.fromMap(map),
      ),
    'New' =>
      HanaBackupDataResponseRecoveryServicesVaultUnionAsNewRecoveryServicesVaultResponse(
        NewRecoveryServicesVaultResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown HanaBackupDataResponseRecoveryServicesVaultUnion discriminator',
    ),
  };
}

final class const HanaBackupDataResponseRecoveryServicesVaultUnionAsExistingRecoveryServicesVaultResponse(
  final ExistingRecoveryServicesVaultResponse value,
) extends HanaBackupDataResponseRecoveryServicesVaultUnion {
  @override
  Map<String, dynamic> toMap() => {'vaultType': 'Existing', ...value.toMap()};
}

final class const HanaBackupDataResponseRecoveryServicesVaultUnionAsNewRecoveryServicesVaultResponse(
  final NewRecoveryServicesVaultResponse value,
) extends HanaBackupDataResponseRecoveryServicesVaultUnion {
  @override
  Map<String, dynamic> toMap() => {'vaultType': 'New', ...value.toMap()};
}
