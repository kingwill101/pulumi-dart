// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lb_trust_store_revocation_trust_store_revocation_args_doc}
/// The set of arguments for TrustStoreRevocation.
/// {@endtemplate}
/// {@macro pulumi_lb_trust_store_revocation_trust_store_revocation_args_doc}
class const TrustStoreRevocationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// S3 Bucket name holding the client certificate CA bundle.
  required final pulumi.Input<String> revocationsS3Bucket,

  /// S3 object key holding the client certificate CA bundle.
  required final pulumi.Input<String> revocationsS3Key,

  /// Version ID of CA bundle S3 bucket object, if versioned, defaults to latest if omitted.
  final pulumi.Input<String?>? revocationsS3ObjectVersion,

  /// Trust Store ARN.
  required final pulumi.Input<String> trustStoreArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'revocationsS3Bucket': revocationsS3Bucket,
      'revocationsS3Key': revocationsS3Key,
      'revocationsS3ObjectVersion': ?revocationsS3ObjectVersion,
      'trustStoreArn': trustStoreArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      revocationsS3Bucket: pulumi.decodeInput(
        map['revocationsS3Bucket'],
        pulumi.decodeString,
      ),
      revocationsS3Key: pulumi.decodeInput(
        map['revocationsS3Key'],
        pulumi.decodeString,
      ),
      revocationsS3ObjectVersion: pulumi.decodeOptionalInput(
        map['revocationsS3ObjectVersion'],
        pulumi.decodeString,
      ),
      trustStoreArn: pulumi.decodeInput(
        map['trustStoreArn'],
        pulumi.decodeString,
      ),
    );
  }
}
