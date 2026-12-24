// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_buckets_bucket.dart';

/// Result data returned by getBuckets.
class const GetBucketsResult({
  /// A list of all retrieved GCS buckets. Structure is defined below.
  final List<GetBucketsBucket>? buckets,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? prefix,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buckets': ?switch (buckets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBucketsBucket, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'prefix': ?prefix,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buckets: pulumi.decodeOptional(
        map['buckets'],
        (value) => pulumi.decodeObjectList(value, GetBucketsBucket.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      prefix: pulumi.decodeOptional(map['prefix'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
