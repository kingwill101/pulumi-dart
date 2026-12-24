// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Filter details to transfer Azure Blobs
class const BlobFilterDetailsResponse({
  /// List of full path of the blobs to be transferred.
  final pulumi.Input<List<String>?>? blobPathList,

  /// Prefix list of the Azure blobs to be transferred.
  final pulumi.Input<List<String>?>? blobPrefixList,

  /// List of blob containers to be transferred.
  final pulumi.Input<List<String>?>? containerList,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobPathList': ?blobPathList,
      'blobPrefixList': ?blobPrefixList,
      'containerList': ?containerList,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobPathList: pulumi.decodeOptionalInput(
        map['blobPathList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      blobPrefixList: pulumi.decodeOptionalInput(
        map['blobPrefixList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      containerList: pulumi.decodeOptionalInput(
        map['containerList'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
