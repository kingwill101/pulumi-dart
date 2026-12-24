// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering OriginAccessIdentity resources.
class const OriginAccessIdentityState({
  /// The origin access identity ARN.
  final pulumi.Input<String?>? arn,

  /// Internal value used by CloudFront to allow future
  /// updates to the origin access identity.
  final pulumi.Input<String?>? callerReference,

  /// A shortcut to the full path for the
  /// origin access identity to use in CloudFront, see below.
  final pulumi.Input<String?>? cloudfrontAccessIdentityPath,

  /// An optional comment for the origin access identity.
  final pulumi.Input<String?>? comment,

  /// The current version of the origin access identity's information.
  /// For example: `E2QWRUHAPOMQZL`.
  final pulumi.Input<String?>? etag,

  /// A pre-generated ARN for use in S3 bucket policies (see below).
  /// Example: `arn:aws:iam::cloudfront:user/CloudFront Origin Access Identity
  /// E2QWRUHAPOMQZL`.
  final pulumi.Input<String?>? iamArn,

  /// The Amazon S3 canonical user ID for the origin
  /// access identity, which you use when giving the origin access identity read
  /// permission to an object in Amazon S3.
  final pulumi.Input<String?>? s3CanonicalUserId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'callerReference': ?callerReference,
      'cloudfrontAccessIdentityPath': ?cloudfrontAccessIdentityPath,
      'comment': ?comment,
      'etag': ?etag,
      'iamArn': ?iamArn,
      's3CanonicalUserId': ?s3CanonicalUserId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      callerReference: pulumi.decodeOptionalInput(
        map['callerReference'],
        pulumi.decodeString,
      ),
      cloudfrontAccessIdentityPath: pulumi.decodeOptionalInput(
        map['cloudfrontAccessIdentityPath'],
        pulumi.decodeString,
      ),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      iamArn: pulumi.decodeOptionalInput(map['iamArn'], pulumi.decodeString),
      s3CanonicalUserId: pulumi.decodeOptionalInput(
        map['s3CanonicalUserId'],
        pulumi.decodeString,
      ),
    );
  }
}
