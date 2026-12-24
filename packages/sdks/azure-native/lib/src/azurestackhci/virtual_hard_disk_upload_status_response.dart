// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The upload status of the virtual hard disk
class const VirtualHardDiskUploadStatusResponse({
  /// VirtualHardDisk upload error code
  final pulumi.Input<String?>? errorCode,

  /// Descriptive upload error message
  final pulumi.Input<String?>? errorMessage,

  /// The progress of the operation in percentage
  final pulumi.Input<double?>? progressPercentage,

  /// The status of Uploading virtual hard disk [Succeeded, Failed, InProgress]
  required final pulumi.Input<String> status,

  /// The uploaded sized of the virtual hard disk in MB
  final pulumi.Input<double?>? uploadedSizeInMB,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCode': ?errorCode,
      'errorMessage': ?errorMessage,
      'progressPercentage': ?progressPercentage,
      'status': status,
      'uploadedSizeInMB': ?uploadedSizeInMB,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCode: pulumi.decodeOptionalInput(
        map['errorCode'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      progressPercentage: pulumi.decodeOptionalInput(
        map['progressPercentage'],
        pulumi.decodeNumber,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      uploadedSizeInMB: pulumi.decodeOptionalInput(
        map['uploadedSizeInMB'],
        pulumi.decodeNumber,
      ),
    );
  }
}
