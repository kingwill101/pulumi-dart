// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cloud_error_response.dart';

/// DataBox Disk Copy Progress
class const DataBoxDiskCopyProgressResponse({
  /// Available actions on the job.
  required final pulumi.Input<List<String>> actions,

  /// Bytes copied during the copy of disk.
  required final pulumi.Input<double> bytesCopied,

  /// Error, if any, in the stage
  required final pulumi.Input<CloudErrorResponse> error,

  /// Indicates the percentage completed for the copy of the disk.
  required final pulumi.Input<int> percentComplete,

  /// The serial number of the disk
  required final pulumi.Input<String> serialNumber,

  /// The Status of the copy
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'bytesCopied': bytesCopied,
      'error':
          pulumi.Input.mapInputValue<CloudErrorResponse, Map<String, dynamic>>(
            error,
            (value) => value.toMap(),
          ),
      'percentComplete': percentComplete,
      'serialNumber': serialNumber,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bytesCopied: pulumi.decodeInput(map['bytesCopied'], pulumi.decodeNumber),
      error: pulumi.decodeObjectInput(map['error'], CloudErrorResponse.fromMap),
      percentComplete: pulumi.decodeInput(
        map['percentComplete'],
        pulumi.decodeInt,
      ),
      serialNumber: pulumi.decodeInput(
        map['serialNumber'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
