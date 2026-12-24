// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input for command that completes sync migration for a database.
class const MigrateSyncCompleteCommandInputResponse({
  /// Time stamp to complete
  final pulumi.Input<String?>? commitTimeStamp,

  /// Name of database
  required final pulumi.Input<String> databaseName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commitTimeStamp': ?commitTimeStamp,
      'databaseName': databaseName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commitTimeStamp: pulumi.decodeOptionalInput(
        map['commitTimeStamp'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
    );
  }
}
