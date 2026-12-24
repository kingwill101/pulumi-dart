// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseClusterBackupRestore({
  /// The timestamp of an existing database cluster backup in ISO8601 combined date and time format. The most recent backup will be used if excluded.
  final pulumi.Input<String?>? backupCreatedAt,

  /// The name of an existing database cluster from which the backup will be restored.
  required final pulumi.Input<String> databaseName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupCreatedAt': ?backupCreatedAt,
      'databaseName': databaseName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupCreatedAt: pulumi.decodeOptionalInput(
        map['backupCreatedAt'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
    );
  }
}
