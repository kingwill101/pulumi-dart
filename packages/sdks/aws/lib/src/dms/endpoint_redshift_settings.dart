// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointRedshiftSettings({
  /// Custom S3 Bucket Object prefix for intermediate storage.
  final pulumi.Input<String?>? bucketFolder,

  /// Custom S3 Bucket name for intermediate storage.
  final pulumi.Input<String?>? bucketName,

  /// The server-side encryption mode that you want to encrypt your intermediate `.csv` object files copied to S3. Defaults to `SSE_S3`. Valid values are `SSE_S3` and `SSE_KMS`.
  final pulumi.Input<String?>? encryptionMode,

  /// ARN or ID of KMS Key to use when `encryptionMode` is `SSE_KMS`.
  final pulumi.Input<String?>? serverSideEncryptionKmsKeyId,

  /// ARN of the IAM Role with permissions to read from or write to the S3 Bucket for intermediate storage.
  final pulumi.Input<String?>? serviceAccessRoleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketFolder': ?bucketFolder,
      'bucketName': ?bucketName,
      'encryptionMode': ?encryptionMode,
      'serverSideEncryptionKmsKeyId': ?serverSideEncryptionKmsKeyId,
      'serviceAccessRoleArn': ?serviceAccessRoleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketFolder: pulumi.decodeOptionalInput(
        map['bucketFolder'],
        pulumi.decodeString,
      ),
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      encryptionMode: pulumi.decodeOptionalInput(
        map['encryptionMode'],
        pulumi.decodeString,
      ),
      serverSideEncryptionKmsKeyId: pulumi.decodeOptionalInput(
        map['serverSideEncryptionKmsKeyId'],
        pulumi.decodeString,
      ),
      serviceAccessRoleArn: pulumi.decodeOptionalInput(
        map['serviceAccessRoleArn'],
        pulumi.decodeString,
      ),
    );
  }
}
