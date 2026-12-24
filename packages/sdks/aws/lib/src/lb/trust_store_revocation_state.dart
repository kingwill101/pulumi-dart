// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering TrustStoreRevocation resources.
class const TrustStoreRevocationState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// AWS assigned RevocationId, (number).
  final pulumi.Input<int?>? revocationId,

  /// S3 Bucket name holding the client certificate CA bundle.
  final pulumi.Input<String?>? revocationsS3Bucket,

  /// S3 object key holding the client certificate CA bundle.
  final pulumi.Input<String?>? revocationsS3Key,

  /// Version ID of CA bundle S3 bucket object, if versioned, defaults to latest if omitted.
  final pulumi.Input<String?>? revocationsS3ObjectVersion,

  /// Trust Store ARN.
  final pulumi.Input<String?>? trustStoreArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'revocationId': ?revocationId,
      'revocationsS3Bucket': ?revocationsS3Bucket,
      'revocationsS3Key': ?revocationsS3Key,
      'revocationsS3ObjectVersion': ?revocationsS3ObjectVersion,
      'trustStoreArn': ?trustStoreArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      revocationId: pulumi.decodeOptionalInput(
        map['revocationId'],
        pulumi.decodeInt,
      ),
      revocationsS3Bucket: pulumi.decodeOptionalInput(
        map['revocationsS3Bucket'],
        pulumi.decodeString,
      ),
      revocationsS3Key: pulumi.decodeOptionalInput(
        map['revocationsS3Key'],
        pulumi.decodeString,
      ),
      revocationsS3ObjectVersion: pulumi.decodeOptionalInput(
        map['revocationsS3ObjectVersion'],
        pulumi.decodeString,
      ),
      trustStoreArn: pulumi.decodeOptionalInput(
        map['trustStoreArn'],
        pulumi.decodeString,
      ),
    );
  }
}
