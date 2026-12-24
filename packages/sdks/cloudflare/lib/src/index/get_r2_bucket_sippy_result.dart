// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_r2_bucket_sippy_destination.dart';
import 'get_r2_bucket_sippy_source.dart';

/// Result data returned by getR2BucketSippy.
class const GetR2BucketSippyResult({
  /// Cloudflare account ID that owns the R2 resource.
  final String? accountId,

  /// Name of the bucket.
  final String? bucketName,

  /// Details about the configured destination bucket.
  final GetR2BucketSippyDestination? destination,

  /// State of Sippy for this bucket.
  final bool? enabled,

  /// Details about the configured source bucket.
  final GetR2BucketSippySource? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bucketName': ?bucketName,
      'destination': ?destination?.toMap(),
      'enabled': ?enabled,
      'source': ?source?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      bucketName: pulumi.decodeOptional(map['bucketName'], pulumi.decodeString),
      destination: pulumi.decodeNullableObject(
        map['destination'],
        GetR2BucketSippyDestination.fromMap,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      source: pulumi.decodeNullableObject(
        map['source'],
        GetR2BucketSippySource.fromMap,
      ),
    );
  }
}
