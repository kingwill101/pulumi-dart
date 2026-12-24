// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SnapshotImportClientData({
  /// A user-defined comment about the disk upload.
  final pulumi.Input<String?>? comment,

  /// The time that the disk upload ends.
  final pulumi.Input<String?>? uploadEnd,

  /// The size of the uploaded disk image, in GiB.
  final pulumi.Input<double?>? uploadSize,

  /// The time that the disk upload starts.
  final pulumi.Input<String?>? uploadStart,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'comment': ?comment,
      'uploadEnd': ?uploadEnd,
      'uploadSize': ?uploadSize,
      'uploadStart': ?uploadStart,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      uploadEnd: pulumi.decodeOptionalInput(
        map['uploadEnd'],
        pulumi.decodeString,
      ),
      uploadSize: pulumi.decodeOptionalInput(
        map['uploadSize'],
        pulumi.decodeNumber,
      ),
      uploadStart: pulumi.decodeOptionalInput(
        map['uploadStart'],
        pulumi.decodeString,
      ),
    );
  }
}
