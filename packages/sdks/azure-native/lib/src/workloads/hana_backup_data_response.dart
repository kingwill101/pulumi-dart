// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dbbackup_policy_properties_response.dart';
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
