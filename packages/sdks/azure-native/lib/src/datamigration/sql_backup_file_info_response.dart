// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information of backup file
class const SqlBackupFileInfoResponse({
  /// Copy Duration in seconds
  required final pulumi.Input<int> copyDuration,

  /// Copy throughput in KBps
  required final pulumi.Input<double> copyThroughput,

  /// Bytes read
  required final pulumi.Input<double> dataRead,

  /// Bytes written
  required final pulumi.Input<double> dataWritten,

  /// Media family sequence number
  required final pulumi.Input<int> familySequenceNumber,

  /// File name.
  required final pulumi.Input<String> fileName,

  /// Status of the file. (Initial, Uploading, Uploaded, Restoring, Restored or Skipped)
  required final pulumi.Input<String> status,

  /// File size in bytes
  required final pulumi.Input<double> totalSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'copyDuration': copyDuration,
      'copyThroughput': copyThroughput,
      'dataRead': dataRead,
      'dataWritten': dataWritten,
      'familySequenceNumber': familySequenceNumber,
      'fileName': fileName,
      'status': status,
      'totalSize': totalSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      copyDuration: pulumi.decodeInput(map['copyDuration'], pulumi.decodeInt),
      copyThroughput: pulumi.decodeInput(
        map['copyThroughput'],
        pulumi.decodeNumber,
      ),
      dataRead: pulumi.decodeInput(map['dataRead'], pulumi.decodeNumber),
      dataWritten: pulumi.decodeInput(map['dataWritten'], pulumi.decodeNumber),
      familySequenceNumber: pulumi.decodeInput(
        map['familySequenceNumber'],
        pulumi.decodeInt,
      ),
      fileName: pulumi.decodeInput(map['fileName'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      totalSize: pulumi.decodeInput(map['totalSize'], pulumi.decodeNumber),
    );
  }
}
