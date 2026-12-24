// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 's3_compatible_metadata_response.dart';

/// An AwsS3CompatibleData resource.
class const AwsS3CompatibleDataResponse({
  /// Specifies the name of the bucket.
  required final pulumi.Input<String> bucketName,

  /// Specifies the endpoint of the storage service.
  required final pulumi.Input<String> endpoint,

  /// Specifies the root path to transfer objects. Must be an empty string or full path name that ends with a '/'. This field is treated as an object prefix. As such, it should generally not begin with a '/'.
  required final pulumi.Input<String> path,

  /// Specifies the region to sign requests with. This can be left blank if requests should be signed with an empty region.
  required final pulumi.Input<String> region,

  /// A S3 compatible metadata.
  required final pulumi.Input<S3CompatibleMetadataResponse> s3Metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'endpoint': endpoint,
      'path': path,
      'region': region,
      's3Metadata':
          pulumi.Input.mapInputValue<
            S3CompatibleMetadataResponse,
            Map<String, dynamic>
          >(s3Metadata, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      s3Metadata: pulumi.decodeObjectInput(
        map['s3Metadata'],
        S3CompatibleMetadataResponse.fromMap,
      ),
    );
  }
}
