// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_exclusion_properties.dart';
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
