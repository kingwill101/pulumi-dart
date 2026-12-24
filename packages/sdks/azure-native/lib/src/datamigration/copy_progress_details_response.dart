// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details on progress of ADF copy activity
class const CopyProgressDetailsResponse({
  /// Copy Duration in seconds
  required final pulumi.Input<int> copyDuration,

  /// Copy Start
  required final pulumi.Input<String> copyStart,

  /// Copy throughput in KBps
  required final pulumi.Input<double> copyThroughput,

  /// Bytes read
  required final pulumi.Input<double> dataRead,

  /// Bytes written
  required final pulumi.Input<double> dataWritten,

  /// Type of parallel copy (Dynamic range, Physical partition, none).
  required final pulumi.Input<String> parallelCopyType,

  /// Rows Copied
  required final pulumi.Input<double> rowsCopied,

  /// Rows read
  required final pulumi.Input<double> rowsRead,

  /// Status of the Copy activity (InProgress, Succeeded, Failed, Canceled).
  required final pulumi.Input<String> status,

  /// Table Name
  required final pulumi.Input<String> tableName,

  /// The degree of parallelization.
  required final pulumi.Input<int> usedParallelCopies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyDuration': copyDuration,
      'copyStart': copyStart,
      'copyThroughput': copyThroughput,
      'dataRead': dataRead,
      'dataWritten': dataWritten,
      'parallelCopyType': parallelCopyType,
      'rowsCopied': rowsCopied,
      'rowsRead': rowsRead,
      'status': status,
      'tableName': tableName,
      'usedParallelCopies': usedParallelCopies,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyDuration: pulumi.decodeInput(map['copyDuration'], pulumi.decodeInt),
      copyStart: pulumi.decodeInput(map['copyStart'], pulumi.decodeString),
      copyThroughput: pulumi.decodeInput(
        map['copyThroughput'],
        pulumi.decodeNumber,
      ),
      dataRead: pulumi.decodeInput(map['dataRead'], pulumi.decodeNumber),
      dataWritten: pulumi.decodeInput(map['dataWritten'], pulumi.decodeNumber),
      parallelCopyType: pulumi.decodeInput(
        map['parallelCopyType'],
        pulumi.decodeString,
      ),
      rowsCopied: pulumi.decodeInput(map['rowsCopied'], pulumi.decodeNumber),
      rowsRead: pulumi.decodeInput(map['rowsRead'], pulumi.decodeNumber),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
      usedParallelCopies: pulumi.decodeInput(
        map['usedParallelCopies'],
        pulumi.decodeInt,
      ),
    );
  }
}
