// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UserPoolDomain resources.
class const UserPoolDomainState({
  /// The AWS account ID for the user pool owner.
  final pulumi.Input<String?>? awsAccountId,

  /// The ARN of an ISSUED ACM certificate in us-east-1 for a custom domain.
  final pulumi.Input<String?>? certificateArn,

  /// The Amazon CloudFront endpoint (e.g. `dpp0gtxikpq3y.cloudfront.net`) that you use as the target of the alias that you set up with your Domain Name Service (DNS) provider.
  final pulumi.Input<String?>? cloudfrontDistribution,

  /// The URL of the CloudFront distribution. This is required to generate the ALIAS `aws.route53.Record`
  final pulumi.Input<String?>? cloudfrontDistributionArn,

  /// The Route 53 hosted zone ID of the CloudFront distribution.
  final pulumi.Input<String?>? cloudfrontDistributionZoneId,

  /// For custom domains, this is the fully-qualified domain name, such as auth.example.com. For Amazon Cognito prefix domains, this is the prefix alone, such as auth.
  final pulumi.Input<String?>? domain,

  /// A version number that indicates the state of managed login for your domain. Valid values: `1` for hosted UI (classic), `2` for the newer managed login with the branding designer.
  final pulumi.Input<int?>? managedLoginVersion,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The S3 bucket where the static files for this domain are stored.
  final pulumi.Input<String?>? s3Bucket,

  /// The user pool ID.
  final pulumi.Input<String?>? userPoolId,

  /// The app version.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsAccountId': ?awsAccountId,
      'certificateArn': ?certificateArn,
      'cloudfrontDistribution': ?cloudfrontDistribution,
      'cloudfrontDistributionArn': ?cloudfrontDistributionArn,
      'cloudfrontDistributionZoneId': ?cloudfrontDistributionZoneId,
      'domain': ?domain,
      'managedLoginVersion': ?managedLoginVersion,
      'region': ?region,
      's3Bucket': ?s3Bucket,
      'userPoolId': ?userPoolId,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsAccountId: pulumi.decodeOptionalInput(
        map['awsAccountId'],
        pulumi.decodeString,
      ),
      certificateArn: pulumi.decodeOptionalInput(
        map['certificateArn'],
        pulumi.decodeString,
      ),
      cloudfrontDistribution: pulumi.decodeOptionalInput(
        map['cloudfrontDistribution'],
        pulumi.decodeString,
      ),
      cloudfrontDistributionArn: pulumi.decodeOptionalInput(
        map['cloudfrontDistributionArn'],
        pulumi.decodeString,
      ),
      cloudfrontDistributionZoneId: pulumi.decodeOptionalInput(
        map['cloudfrontDistributionZoneId'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      managedLoginVersion: pulumi.decodeOptionalInput(
        map['managedLoginVersion'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3Bucket: pulumi.decodeOptionalInput(
        map['s3Bucket'],
        pulumi.decodeString,
      ),
      userPoolId: pulumi.decodeOptionalInput(
        map['userPoolId'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
