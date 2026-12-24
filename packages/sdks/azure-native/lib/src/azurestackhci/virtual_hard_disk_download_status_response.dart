// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The download status of the virtual hard disk
class const VirtualHardDiskDownloadStatusResponse({
  /// The downloaded sized of the virtual hard disk in MB
  final pulumi.Input<double?>? downloadedSizeInMB,

  /// The progress of the operation in percentage
  final pulumi.Input<double?>? progressPercentage,

  /// The status of Uploading virtual hard disk [Succeeded, Failed, InProgress]
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'downloadedSizeInMB': ?downloadedSizeInMB,
      'progressPercentage': ?progressPercentage,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      downloadedSizeInMB: pulumi.decodeOptionalInput(
        map['downloadedSizeInMB'],
        pulumi.decodeNumber,
      ),
      progressPercentage: pulumi.decodeOptionalInput(
        map['progressPercentage'],
        pulumi.decodeNumber,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
