import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_exclusion_properties_response.dart';
import 'existing_recovery_services_vault_response.dart';
import 'new_recovery_services_vault_response.dart';
import 'vmbackup_policy_properties_response.dart';

/// Defines the VM Backup data for a virtual instance for SAP.
class const VMBackupDataResponse({
  /// Defines the policy properties for virtual machine backup.
  required final pulumi.Input<VMBackupPolicyPropertiesResponse> backupPolicy,

  /// The type of backup, VM, SQL or HANA.
  /// Expected value is 'VM'.
  required final pulumi.Input<String> backupType,

  /// Defines the disk exclusion properties for virtual machine backup.
  final pulumi.Input<DiskExclusionPropertiesResponse?>? diskExclusionProperties,

  /// The properties of the recovery services vault used for backup.
  required final pulumi.Input<dynamic> recoveryServicesVault,
}) {
  /// Typed view of [recoveryServicesVault].
  pulumi.Output<VMBackupDataResponseRecoveryServicesVaultUnion>
  get recoveryServicesVaultValue =>
      pulumi.decodeUnionInput<VMBackupDataResponseRecoveryServicesVaultUnion>(
        recoveryServicesVault,
        VMBackupDataResponseRecoveryServicesVaultUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicy':
          pulumi.Input.mapInputValue<
            VMBackupPolicyPropertiesResponse,
            Map<String, dynamic>
          >(backupPolicy, (value) => value.toMap()),
      'backupType': backupType,
      'diskExclusionProperties':
          ?pulumi.Input.mapOptionalInputValue<
            DiskExclusionPropertiesResponse,
            Map<String, dynamic>
          >(diskExclusionProperties, (value) => value.toMap()),
      'recoveryServicesVault': recoveryServicesVault,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicy: pulumi.decodeObjectInput(
        map['backupPolicy'],
        VMBackupPolicyPropertiesResponse.fromMap,
      ),
      backupType: pulumi.decodeInput(map['backupType'], pulumi.decodeString),
      diskExclusionProperties: pulumi.decodeOptionalObjectInput(
        map['diskExclusionProperties'],
        DiskExclusionPropertiesResponse.fromMap,
      ),
      recoveryServicesVault: pulumi.decodeInput(
        map['recoveryServicesVault'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'vaultType' wire property.
sealed class VMBackupDataResponseRecoveryServicesVaultUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    VMBackupDataResponseRecoveryServicesVaultUnion item => item,
    ExistingRecoveryServicesVaultResponse item =>
      VMBackupDataResponseRecoveryServicesVaultUnionAsExistingRecoveryServicesVaultResponse(
        item,
      ),
    NewRecoveryServicesVaultResponse item =>
      VMBackupDataResponseRecoveryServicesVaultUnionAsNewRecoveryServicesVaultResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      VMBackupDataResponseRecoveryServicesVaultUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid VMBackupDataResponseRecoveryServicesVaultUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['vaultType']) {
    'Existing' =>
      VMBackupDataResponseRecoveryServicesVaultUnionAsExistingRecoveryServicesVaultResponse(
        ExistingRecoveryServicesVaultResponse.fromMap(map),
      ),
    'New' =>
      VMBackupDataResponseRecoveryServicesVaultUnionAsNewRecoveryServicesVaultResponse(
        NewRecoveryServicesVaultResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown VMBackupDataResponseRecoveryServicesVaultUnion discriminator',
    ),
  };
}

final class const VMBackupDataResponseRecoveryServicesVaultUnionAsExistingRecoveryServicesVaultResponse(
  final ExistingRecoveryServicesVaultResponse value,
) extends VMBackupDataResponseRecoveryServicesVaultUnion {
  @override
  Map<String, dynamic> toMap() => {'vaultType': 'Existing', ...value.toMap()};
}

final class const VMBackupDataResponseRecoveryServicesVaultUnionAsNewRecoveryServicesVaultResponse(
  final NewRecoveryServicesVaultResponse value,
) extends VMBackupDataResponseRecoveryServicesVaultUnion {
  @override
  Map<String, dynamic> toMap() => {'vaultType': 'New', ...value.toMap()};
}
