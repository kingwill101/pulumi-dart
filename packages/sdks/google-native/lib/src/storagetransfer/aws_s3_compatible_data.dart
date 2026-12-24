// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 's3_compatible_metadata.dart';

/// An AwsS3CompatibleData resource.
class const AwsS3CompatibleData({
  /// Specifies the name of the bucket.
  required final pulumi.Input<String> bucketName,

  /// Specifies the endpoint of the storage service.
  required final pulumi.Input<String> endpoint,

  /// Specifies the root path to transfer objects. Must be an empty string or full path name that ends with a '/'. This field is treated as an object prefix. As such, it should generally not begin with a '/'.
  final pulumi.Input<String?>? path,

  /// Specifies the region to sign requests with. This can be left blank if requests should be signed with an empty region.
  final pulumi.Input<String?>? region,

  /// A S3 compatible metadata.
  final pulumi.Input<S3CompatibleMetadata?>? s3Metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'endpoint': endpoint,
      'path': ?path,
      'region': ?region,
      's3Metadata':
          ?pulumi.Input.mapOptionalInputValue<
            S3CompatibleMetadata,
            Map<String, dynamic>
          >(s3Metadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3Metadata: pulumi.decodeOptionalObjectInput(
        map['s3Metadata'],
        S3CompatibleMetadata.fromMap,
      ),
    );
  }
}
