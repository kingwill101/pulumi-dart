// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Synchronization details at data set level
class const SynchronizationDetailsResponse({
  /// Id of data set
  required final pulumi.Input<String> dataSetId,

  /// Type of the data set
  required final pulumi.Input<String> dataSetType,

  /// Duration of data set level copy
  required final pulumi.Input<int> durationMs,

  /// End time of data set level copy
  required final pulumi.Input<String> endTime,

  /// The number of files read from the source data set
  required final pulumi.Input<double> filesRead,

  /// The number of files written into the sink data set
  required final pulumi.Input<double> filesWritten,

  /// Error message if any
  required final pulumi.Input<String> message,

  /// Name of the data set
  required final pulumi.Input<String> name,

  /// The number of files copied into the sink data set
  required final pulumi.Input<double> rowsCopied,

  /// The number of rows read from the source data set.
  required final pulumi.Input<double> rowsRead,

  /// The size of the data read from the source data set in bytes
  required final pulumi.Input<double> sizeRead,

  /// The size of the data written into the sink data set in bytes
  required final pulumi.Input<double> sizeWritten,

  /// Start time of data set level copy
  required final pulumi.Input<String> startTime,

  /// Raw Status
  required final pulumi.Input<String> status,

  /// The vCore units consumed for the data set synchronization
  required final pulumi.Input<double> vCore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataSetId': dataSetId,
      'dataSetType': dataSetType,
      'durationMs': durationMs,
      'endTime': endTime,
      'filesRead': filesRead,
      'filesWritten': filesWritten,
      'message': message,
      'name': name,
      'rowsCopied': rowsCopied,
      'rowsRead': rowsRead,
      'sizeRead': sizeRead,
      'sizeWritten': sizeWritten,
      'startTime': startTime,
      'status': status,
      'vCore': vCore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataSetId: pulumi.decodeInput(map['dataSetId'], pulumi.decodeString),
      dataSetType: pulumi.decodeInput(map['dataSetType'], pulumi.decodeString),
      durationMs: pulumi.decodeInput(map['durationMs'], pulumi.decodeInt),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      filesRead: pulumi.decodeInput(map['filesRead'], pulumi.decodeNumber),
      filesWritten: pulumi.decodeInput(
        map['filesWritten'],
        pulumi.decodeNumber,
      ),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      rowsCopied: pulumi.decodeInput(map['rowsCopied'], pulumi.decodeNumber),
      rowsRead: pulumi.decodeInput(map['rowsRead'], pulumi.decodeNumber),
      sizeRead: pulumi.decodeInput(map['sizeRead'], pulumi.decodeNumber),
      sizeWritten: pulumi.decodeInput(map['sizeWritten'], pulumi.decodeNumber),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      vCore: pulumi.decodeInput(map['vCore'], pulumi.decodeNumber),
    );
  }
}
