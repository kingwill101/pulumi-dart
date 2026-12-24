// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutonomousDatabaseSourceConfigurationPointInTimeRestore({
  /// List of tablespace IDs to clone.
  final pulumi.Input<List<int>?>? cloneTableSpaceLists,

  /// Clone type.
  required final pulumi.Input<String> cloneType,

  /// ID of the source Autonomous Database.
  required final pulumi.Input<String> sourceAutonomousDatabaseId,

  /// RFC3339 timestamp to which the database is restored.
  final pulumi.Input<String?>? timestamp,

  /// Whether to use the latest available backup timestamp.
  final pulumi.Input<bool?>? useLatestAvailableBackupTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloneTableSpaceLists': ?cloneTableSpaceLists,
      'cloneType': cloneType,
      'sourceAutonomousDatabaseId': sourceAutonomousDatabaseId,
      'timestamp': ?timestamp,
      'useLatestAvailableBackupTimestamp': ?useLatestAvailableBackupTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloneTableSpaceLists: pulumi.decodeOptionalInput(
        map['cloneTableSpaceLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      cloneType: pulumi.decodeInput(map['cloneType'], pulumi.decodeString),
      sourceAutonomousDatabaseId: pulumi.decodeInput(
        map['sourceAutonomousDatabaseId'],
        pulumi.decodeString,
      ),
      timestamp: pulumi.decodeOptionalInput(
        map['timestamp'],
        pulumi.decodeString,
      ),
      useLatestAvailableBackupTimestamp: pulumi.decodeOptionalInput(
        map['useLatestAvailableBackupTimestamp'],
        pulumi.decodeBool,
      ),
    );
  }
}
