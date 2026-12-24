// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Elastic Backup properties
class ElasticBackupPropertiesResponse {
  /// Type of backup Manual or Scheduled
  final pulumi.Input<String> backupType;

  /// The completion date of the backup
  final pulumi.Input<String> completionDate;

  /// The creation date of the backup
  final pulumi.Input<String> creationDate;

  /// ResourceId used to identify the elastic backup policy
  final pulumi.Input<String> elasticBackupPolicyResourceId;

  /// ResourceId used to identify the elastic snapshot resource. This is required when an existing snapshot needs to be used for creating a manual backup
  final pulumi.Input<String?>? elasticSnapshotResourceId;

  /// ResourceId used to identify the Elastic Volume
  final pulumi.Input<String> elasticVolumeResourceId;

  /// Failure reason
  final pulumi.Input<String> failureReason;

  /// Label for backup
  final pulumi.Input<String?>? label;

  /// Azure lifecycle management.
  final pulumi.Input<String> provisioningState;

  /// Size of backup in bytes
  final pulumi.Input<double> size;

  /// The snapshot creation date of the backup
  final pulumi.Input<String> snapshotCreationDate;

  /// Manual backup using an already existing snapshot. This will always be CreateNewSnapshot for scheduled backups and UseExistingSnapshot/CreateNewSnapshot for manual backups
  final pulumi.Input<String?>? snapshotUsage;

  /// Specifies if the backup is for a large volume.
  final pulumi.Input<String> volumeSize;

  /// Creates a new [ElasticBackupPropertiesResponse].
  /// [backupType] Type of backup Manual or Scheduled
  /// [completionDate] The completion date of the backup
  /// [creationDate] The creation date of the backup
  /// [elasticBackupPolicyResourceId] ResourceId used to identify the elastic backup policy
  /// [elasticSnapshotResourceId] ResourceId used to identify the elastic snapshot resource. This is required when an existing snapshot needs to be used for creating a manual backup
  /// [elasticVolumeResourceId] ResourceId used to identify the Elastic Volume
  /// [failureReason] Failure reason
  /// [label] Label for backup
  /// [provisioningState] Azure lifecycle management.
  /// [size] Size of backup in bytes
  /// [snapshotCreationDate] The snapshot creation date of the backup
  /// [snapshotUsage] Manual backup using an already existing snapshot. This will always be CreateNewSnapshot for scheduled backups and UseExistingSnapshot/CreateNewSnapshot for manual backups
  /// [volumeSize] Specifies if the backup is for a large volume.
  new({
    required this.backupType,
    required this.completionDate,
    required this.creationDate,
    required this.elasticBackupPolicyResourceId,
    this.elasticSnapshotResourceId,
    required this.elasticVolumeResourceId,
    required this.failureReason,
    this.label,
    required this.provisioningState,
    required this.size,
    required this.snapshotCreationDate,
    pulumi.Input<String?>? snapshotUsage,
    required this.volumeSize,
  }) : snapshotUsage =
           snapshotUsage ?? pulumi.Input.fromValue('CreateNewSnapshot');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupType': backupType,
      'completionDate': completionDate,
      'creationDate': creationDate,
      'elasticBackupPolicyResourceId': elasticBackupPolicyResourceId,
      'elasticSnapshotResourceId': ?elasticSnapshotResourceId,
      'elasticVolumeResourceId': elasticVolumeResourceId,
      'failureReason': failureReason,
      'label': ?label,
      'provisioningState': provisioningState,
      'size': size,
      'snapshotCreationDate': snapshotCreationDate,
      'snapshotUsage': ?snapshotUsage,
      'volumeSize': volumeSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupType: pulumi.decodeInput(map['backupType'], pulumi.decodeString),
      completionDate: pulumi.decodeInput(
        map['completionDate'],
        pulumi.decodeString,
      ),
      creationDate: pulumi.decodeInput(
        map['creationDate'],
        pulumi.decodeString,
      ),
      elasticBackupPolicyResourceId: pulumi.decodeInput(
        map['elasticBackupPolicyResourceId'],
        pulumi.decodeString,
      ),
      elasticSnapshotResourceId: pulumi.decodeOptionalInput(
        map['elasticSnapshotResourceId'],
        pulumi.decodeString,
      ),
      elasticVolumeResourceId: pulumi.decodeInput(
        map['elasticVolumeResourceId'],
        pulumi.decodeString,
      ),
      failureReason: pulumi.decodeInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeOptionalInput(map['label'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeNumber),
      snapshotCreationDate: pulumi.decodeInput(
        map['snapshotCreationDate'],
        pulumi.decodeString,
      ),
      snapshotUsage: pulumi.decodeOptionalInput(
        map['snapshotUsage'],
        pulumi.decodeString,
      ),
      volumeSize: pulumi.decodeInput(map['volumeSize'], pulumi.decodeString),
    );
  }
}
