// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'transfer_job_transfer_spec_aws_s3_compatible_data_source_s3_metadata.dart';

class const TransferJobTransferSpecAwsS3CompatibleDataSource({
  /// Name of the bucket.
  required final pulumi.Input<String> bucketName,

  /// Endpoint of the storage service.
  required final pulumi.Input<String> endpoint,

  /// Specifies the path to transfer objects.
  final pulumi.Input<String?>? path,

  /// Specifies the region to sign requests with. This can be left blank if requests should be signed with an empty region.
  final pulumi.Input<String?>? region,

  /// S3 compatible metadata.
  final pulumi.Input<
    TransferJobTransferSpecAwsS3CompatibleDataSourceS3Metadata?
  >?
  s3Metadata,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketName': bucketName,
      'endpoint': endpoint,
      'path': ?path,
      'region': ?region,
      's3Metadata':
          ?pulumi.Input.mapOptionalInputValue<
            TransferJobTransferSpecAwsS3CompatibleDataSourceS3Metadata,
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
        TransferJobTransferSpecAwsS3CompatibleDataSourceS3Metadata.fromMap,
      ),
    );
  }
}
