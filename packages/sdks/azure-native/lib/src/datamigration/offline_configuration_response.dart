// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Offline configuration
class const OfflineConfigurationResponse({
  /// Last backup name for offline migration. This is optional for migrations from file share. If it is not provided, then the service will determine the last backup file name based on latest backup files present in file share.
  final pulumi.Input<String?>? lastBackupName,

  /// Offline migration
  final pulumi.Input<bool?>? offline,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastBackupName': ?lastBackupName,
      'offline': ?offline,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastBackupName: pulumi.decodeOptionalInput(
        map['lastBackupName'],
        pulumi.decodeString,
      ),
      offline: pulumi.decodeOptionalInput(map['offline'], pulumi.decodeBool),
    );
  }
}
