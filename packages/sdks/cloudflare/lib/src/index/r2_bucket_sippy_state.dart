// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'r2_bucket_sippy_destination.dart';
import 'r2_bucket_sippy_source.dart';

/// Input properties used for looking up and filtering R2BucketSippy resources.
class const R2BucketSippyState({
  /// Cloudflare account ID that owns the R2 resource.
  final pulumi.Input<String?>? accountId,

  /// Name of the bucket.
  final pulumi.Input<String?>? bucketName,

  /// R2 bucket to copy objects to.
  final pulumi.Input<R2BucketSippyDestination?>? destination,

  /// State of Sippy for this bucket.
  final pulumi.Input<bool?>? enabled,

  /// Jurisdiction of the bucket
  final pulumi.Input<String?>? jurisdiction,

  /// AWS S3 bucket to copy objects from.
  final pulumi.Input<R2BucketSippySource?>? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'bucketName': ?bucketName,
      'destination':
          ?pulumi.Input.mapOptionalInputValue<
            R2BucketSippyDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'enabled': ?enabled,
      'jurisdiction': ?jurisdiction,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            R2BucketSippySource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeOptionalObjectInput(
        map['destination'],
        R2BucketSippyDestination.fromMap,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        R2BucketSippySource.fromMap,
      ),
    );
  }
}
