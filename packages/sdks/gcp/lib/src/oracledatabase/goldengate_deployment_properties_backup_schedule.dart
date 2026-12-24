// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateDeploymentPropertiesBackupSchedule({
  /// (Output)
  /// The timestamp of when the backup was scheduled.
  final pulumi.Input<String?>? backupScheduledTime,

  /// (Output)
  /// The bucket name.
  final pulumi.Input<String?>? bucket,

  /// (Output)
  /// The compartment id.
  final pulumi.Input<String?>? compartmentId,

  /// (Output)
  /// The frequency backup scheduled.
  /// Possible values:
  /// DAILY
  /// WEEKLY
  /// MONTHLY
  final pulumi.Input<String?>? frequencyBackupScheduled,

  /// (Output)
  /// If metadata only.
  final pulumi.Input<bool?>? metadataOnly,

  /// (Output)
  /// The namespace name.
  final pulumi.Input<String?>? namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupScheduledTime': ?backupScheduledTime,
      'bucket': ?bucket,
      'compartmentId': ?compartmentId,
      'frequencyBackupScheduled': ?frequencyBackupScheduled,
      'metadataOnly': ?metadataOnly,
      'namespace': ?namespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupScheduledTime: pulumi.decodeOptionalInput(
        map['backupScheduledTime'],
        pulumi.decodeString,
      ),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      compartmentId: pulumi.decodeOptionalInput(
        map['compartmentId'],
        pulumi.decodeString,
      ),
      frequencyBackupScheduled: pulumi.decodeOptionalInput(
        map['frequencyBackupScheduled'],
        pulumi.decodeString,
      ),
      metadataOnly: pulumi.decodeOptionalInput(
        map['metadataOnly'],
        pulumi.decodeBool,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
    );
  }
}
