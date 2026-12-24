// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PipelineContentConfig({
  /// The Amazon S3 bucket in which you want Elastic Transcoder to save transcoded files and playlists.
  final pulumi.Input<String?>? bucket,

  /// The Amazon S3 storage class, `Standard` or `ReducedRedundancy`, that you want Elastic Transcoder to assign to the files and playlists that it stores in your Amazon S3 bucket.
  final pulumi.Input<String?>? storageClass,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucket': ?bucket, 'storageClass': ?storageClass};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      storageClass: pulumi.decodeOptionalInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
    );
  }
}
