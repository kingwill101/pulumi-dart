// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_buckets_bucket.dart';

/// Result data returned by getBuckets.
class const GetBucketsResult({
  /// Bucket region.
  final String? bucketRegion,

  /// List of bucket objects:
  final List<GetBucketsBucket>? buckets,
  final int? maxBuckets,
  final String? prefix,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketRegion': ?bucketRegion,
      'buckets': ?switch (buckets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBucketsBucket, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'maxBuckets': ?maxBuckets,
      'prefix': ?prefix,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketRegion: pulumi.decodeOptional(
        map['bucketRegion'],
        pulumi.decodeString,
      ),
      buckets: pulumi.decodeOptional(
        map['buckets'],
        (value) => pulumi.decodeObjectList(value, GetBucketsBucket.fromMap),
      ),
      maxBuckets: pulumi.decodeOptional(map['maxBuckets'], pulumi.decodeInt),
      prefix: pulumi.decodeOptional(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
