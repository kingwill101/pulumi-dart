// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getOriginAccessIdentity.
class const GetOriginAccessIdentityResult({
  /// The origin access identity ARN.
  final String? arn,

  /// Internal value used by CloudFront to allow future
  /// updates to the origin access identity.
  final String? callerReference,

  /// A shortcut to the full path for the
  /// origin access identity to use in CloudFront, see below.
  final String? cloudfrontAccessIdentityPath,

  /// An optional comment for the origin access identity.
  final String? comment,

  /// Current version of the origin access identity's information.
  /// For example: `E2QWRUHAPOMQZL`.
  final String? etag,

  /// Pre-generated ARN for use in S3 bucket policies (see below).
  /// Example: `arn:aws:iam::cloudfront:user/CloudFront Origin Access Identity
  /// E2QWRUHAPOMQZL`.
  final String? iamArn,
  final String? id,

  /// The Amazon S3 canonical user ID for the origin
  /// access identity, which you use when giving the origin access identity read
  /// permission to an object in Amazon S3.
  final String? s3CanonicalUserId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'callerReference': ?callerReference,
      'cloudfrontAccessIdentityPath': ?cloudfrontAccessIdentityPath,
      'comment': ?comment,
      'etag': ?etag,
      'iamArn': ?iamArn,
      'id': ?id,
      's3CanonicalUserId': ?s3CanonicalUserId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      callerReference: pulumi.decodeOptional(
        map['callerReference'],
        pulumi.decodeString,
      ),
      cloudfrontAccessIdentityPath: pulumi.decodeOptional(
        map['cloudfrontAccessIdentityPath'],
        pulumi.decodeString,
      ),
      comment: pulumi.decodeOptional(map['comment'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      iamArn: pulumi.decodeOptional(map['iamArn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      s3CanonicalUserId: pulumi.decodeOptional(
        map['s3CanonicalUserId'],
        pulumi.decodeString,
      ),
    );
  }
}
