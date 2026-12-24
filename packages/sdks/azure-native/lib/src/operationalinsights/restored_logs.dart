// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Restore parameters.
class const RestoredLogs({
  /// The timestamp to end the restore by (UTC).
  final pulumi.Input<String?>? endRestoreTime,

  /// The table to restore data from.
  final pulumi.Input<String?>? sourceTable,

  /// The timestamp to start the restore from (UTC).
  final pulumi.Input<String?>? startRestoreTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endRestoreTime': ?endRestoreTime,
      'sourceTable': ?sourceTable,
      'startRestoreTime': ?startRestoreTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endRestoreTime: pulumi.decodeOptionalInput(
        map['endRestoreTime'],
        pulumi.decodeString,
      ),
      sourceTable: pulumi.decodeOptionalInput(
        map['sourceTable'],
        pulumi.decodeString,
      ),
      startRestoreTime: pulumi.decodeOptionalInput(
        map['startRestoreTime'],
        pulumi.decodeString,
      ),
    );
  }
}
