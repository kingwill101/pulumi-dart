// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'disk_exclusion_properties_response.dart';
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
