// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Restore parameters.
class const RestoredLogsResponse({
  /// Search results table async operation id.
  required final pulumi.Input<String> azureAsyncOperationId,

  /// The timestamp to end the restore by (UTC).
  final pulumi.Input<String?>? endRestoreTime,

  /// The table to restore data from.
  final pulumi.Input<String?>? sourceTable,

  /// The timestamp to start the restore from (UTC).
  final pulumi.Input<String?>? startRestoreTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureAsyncOperationId': azureAsyncOperationId,
      'endRestoreTime': ?endRestoreTime,
      'sourceTable': ?sourceTable,
      'startRestoreTime': ?startRestoreTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureAsyncOperationId: pulumi.decodeInput(
        map['azureAsyncOperationId'],
        pulumi.decodeString,
      ),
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
