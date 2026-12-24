// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const StorageDefaultBucketBucket({
  /// (Output)
  /// The last segment of bucket.name.
  final pulumi.Input<String?>? bucketId,

  /// (Output)
  /// The resource name of the bucket in the format
  /// projects/PROJECT_IDENTIFIER/buckets/BUCKET_ID
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucketId': ?bucketId, 'name': ?name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketId: pulumi.decodeOptionalInput(
        map['bucketId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
