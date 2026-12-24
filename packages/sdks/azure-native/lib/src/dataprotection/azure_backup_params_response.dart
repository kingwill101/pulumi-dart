// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure backup parameters
class const AzureBackupParamsResponse({
  /// BackupType ; Full/Incremental etc
  required final pulumi.Input<String> backupType,

  /// Type of the specific object - used for deserializing
  /// Expected value is 'AzureBackupParams'.
  required final pulumi.Input<String> objectType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupType': backupType,
      'objectType': objectType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupType: pulumi.decodeInput(map['backupType'], pulumi.decodeString),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
    );
  }
}
