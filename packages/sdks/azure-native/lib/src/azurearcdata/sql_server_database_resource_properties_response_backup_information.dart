// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SqlServerDatabaseResourcePropertiesResponseBackupInformation({
  /// Date time of last full backup.
  final pulumi.Input<String?>? lastFullBackup,

  /// Date time of last log backup.
  final pulumi.Input<String?>? lastLogBackup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastFullBackup': ?lastFullBackup,
      'lastLogBackup': ?lastLogBackup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastFullBackup: pulumi.decodeOptionalInput(
        map['lastFullBackup'],
        pulumi.decodeString,
      ),
      lastLogBackup: pulumi.decodeOptionalInput(
        map['lastLogBackup'],
        pulumi.decodeString,
      ),
    );
  }
}
