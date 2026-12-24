// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dbbackup_policy_properties.dart';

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
