// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_backup_policy.dart';

/// {@template pulumi_efs_backup_policy_backup_policy_args_doc}
/// The set of arguments for BackupPolicy.
/// {@endtemplate}
/// {@macro pulumi_efs_backup_policy_backup_policy_args_doc}
class const BackupPolicyArgs({
  /// A backupPolicy object (documented below).
  required final pulumi.Input<BackupPolicyBackupPolicy> backupPolicy,

  /// The ID of the EFS file system.
  required final pulumi.Input<String> fileSystemId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupPolicy':
          pulumi.Input.mapInputValue<
            BackupPolicyBackupPolicy,
            Map<String, dynamic>
          >(backupPolicy, (value) => value.toMap()),
      'fileSystemId': fileSystemId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupPolicy: pulumi.decodeObjectInput(
        map['backupPolicy'],
        BackupPolicyBackupPolicy.fromMap,
      ),
      fileSystemId: pulumi.decodeInput(
        map['fileSystemId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
