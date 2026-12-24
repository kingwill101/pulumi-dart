// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_info_response.dart';

/// Information about the database restore.
class const RestoreInfoResponse({
  /// Information about the backup used to restore the database. The backup may no longer exist.
  required final pulumi.Input<BackupInfoResponse> backupInfo,

  /// The type of the restore source.
  required final pulumi.Input<String> sourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupInfo':
          pulumi.Input.mapInputValue<BackupInfoResponse, Map<String, dynamic>>(
            backupInfo,
            (value) => value.toMap(),
          ),
      'sourceType': sourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupInfo: pulumi.decodeObjectInput(
        map['backupInfo'],
        BackupInfoResponse.fromMap,
      ),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
    );
  }
}
