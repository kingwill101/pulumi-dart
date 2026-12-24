// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabaseSourceConfigurationRestoreFromBackup({
  /// ID of the Autonomous Database backup.
  required final pulumi.Input<String> autonomousDatabaseBackupId,

  /// List of tablespace IDs to clone.
  final pulumi.Input<List<int>?>? cloneTableSpaceLists,

  /// Clone type.
  required final pulumi.Input<String> cloneType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autonomousDatabaseBackupId': autonomousDatabaseBackupId,
      'cloneTableSpaceLists': ?cloneTableSpaceLists,
      'cloneType': cloneType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autonomousDatabaseBackupId: pulumi.decodeInput(
        map['autonomousDatabaseBackupId'],
        pulumi.decodeString,
      ),
      cloneTableSpaceLists: pulumi.decodeOptionalInput(
        map['cloneTableSpaceLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      cloneType: pulumi.decodeInput(map['cloneType'], pulumi.decodeString),
    );
  }
}
