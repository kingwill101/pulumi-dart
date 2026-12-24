// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A property containing information about the blobs to be exported for an export job. This property is required for export jobs, but must not be specified for import jobs.
class const ExportResponse({
  /// The relative URI to the block blob that contains the list of blob paths or blob path prefixes as defined above, beginning with the container name. If the blob is in root container, the URI must begin with $root.
  final pulumi.Input<String?>? blobListBlobPath,

  /// A collection of blob-path strings.
  final pulumi.Input<List<String>?>? blobPath,

  /// A collection of blob-prefix strings.
  final pulumi.Input<List<String>?>? blobPathPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blobListBlobPath': ?blobListBlobPath,
      'blobPath': ?blobPath,
      'blobPathPrefix': ?blobPathPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blobListBlobPath: pulumi.decodeOptionalInput(
        map['blobListBlobPath'],
        pulumi.decodeString,
      ),
      blobPath: pulumi.decodeOptionalInput(
        map['blobPath'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      blobPathPrefix: pulumi.decodeOptionalInput(
        map['blobPathPrefix'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
