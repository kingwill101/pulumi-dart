// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about a backup.
class const BackupInfoResponse({
  /// Name of the backup.
  required final pulumi.Input<String> backup,

  /// The time the CreateBackup request was received.
  required final pulumi.Input<String> createTime,

  /// Name of the database the backup was created from.
  required final pulumi.Input<String> sourceDatabase,

  /// The backup contains an externally consistent copy of `source_database` at the timestamp specified by `version_time`. If the CreateBackup request did not specify `version_time`, the `version_time` of the backup is equivalent to the `create_time`.
  required final pulumi.Input<String> versionTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backup': backup,
      'createTime': createTime,
      'sourceDatabase': sourceDatabase,
      'versionTime': versionTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backup: pulumi.decodeInput(map['backup'], pulumi.decodeString),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      sourceDatabase: pulumi.decodeInput(
        map['sourceDatabase'],
        pulumi.decodeString,
      ),
      versionTime: pulumi.decodeInput(map['versionTime'], pulumi.decodeString),
    );
  }
}
