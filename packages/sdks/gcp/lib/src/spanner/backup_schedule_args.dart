// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_schedule_encryption_config.dart';
import 'backup_schedule_spec.dart';

/// {@template pulumi_spanner_backup_schedule_backup_schedule_args_doc}
/// The set of arguments for BackupSchedule.
/// {@endtemplate}
/// {@macro pulumi_spanner_backup_schedule_backup_schedule_args_doc}
class const BackupScheduleArgs({
  /// The database to create the backup schedule on.
  required final pulumi.Input<String> database,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Configuration for the encryption of the backup schedule.
  /// Structure is documented below.
  final pulumi.Input<BackupScheduleEncryptionConfig?>? encryptionConfig,

  /// The schedule creates only full backups..
  final pulumi.Input<Map<String, dynamic>?>? fullBackupSpec,

  /// The schedule creates incremental backup chains.
  final pulumi.Input<Map<String, dynamic>?>? incrementalBackupSpec,

  /// The instance to create the database on.
  required final pulumi.Input<String> instance,

  /// A unique identifier for the backup schedule, which cannot be changed after
  /// the backup schedule is created. Values are of the form [a-z][-a-z0-9]*[a-z0-9].
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// At what relative time in the future, compared to its creation time, the backup should be deleted, e.g. keep backups for 7 days.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: '3.5s'.
  /// You can set this to a value up to 366 days.
  required final pulumi.Input<String> retentionDuration,

  /// Defines specifications of the backup schedule.
  /// Structure is documented below.
  final pulumi.Input<BackupScheduleSpec?>? spec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'deletionPolicy': ?deletionPolicy,
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BackupScheduleEncryptionConfig,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'fullBackupSpec': ?fullBackupSpec,
      'incrementalBackupSpec': ?incrementalBackupSpec,
      'instance': instance,
      'name': ?name,
      'project': ?project,
      'retentionDuration': retentionDuration,
      'spec':
          ?pulumi.Input.mapOptionalInputValue<
            BackupScheduleSpec,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        BackupScheduleEncryptionConfig.fromMap,
      ),
      fullBackupSpec: pulumi.decodeOptionalInput(
        map['fullBackupSpec'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      incrementalBackupSpec: pulumi.decodeOptionalInput(
        map['incrementalBackupSpec'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      instance: pulumi.decodeInput(map['instance'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      retentionDuration: pulumi.decodeInput(
        map['retentionDuration'],
        pulumi.decodeString,
      ),
      spec: pulumi.decodeOptionalObjectInput(
        map['spec'],
        BackupScheduleSpec.fromMap,
      ),
    );
  }
}
