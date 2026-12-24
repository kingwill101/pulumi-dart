// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getBucket.
class const GetBucketResult({
  /// ARN of the bucket. Will be of format `arn:aws:s3:::bucketname`.
  final String? arn,
  final String? bucket,

  /// Bucket domain name. Will be of format `bucketname.s3.amazonaws.com`.
  final String? bucketDomainName,

  /// AWS region this bucket resides in.
  final String? bucketRegion,

  /// Bucket region-specific domain name. The bucket domain name including the region name. Please refer to the [S3 endpoints reference](https://docs.aws.amazon.com/general/latest/gr/s3.html#s3_region) for format. Note: AWS CloudFront allows specifying an S3 region-specific endpoint when creating an S3 origin. This will prevent redirect issues from CloudFront to the S3 Origin URL. For more information, see the [Virtual Hosted-Style Requests for Other Regions](https://docs.aws.amazon.com/AmazonS3/latest/userguide/VirtualHosting.html#deprecated-global-endpoint) section in the AWS S3 User Guide.
  final String? bucketRegionalDomainName,

  /// [Route 53 Hosted Zone ID](https://docs.aws.amazon.com/general/latest/gr/rande.html#s3_website_region_endpoints) for this bucket's region.
  final String? hostedZoneId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// Domain of the website endpoint, if the bucket is configured with a website. If not, this will be an empty string. This is used to create Route 53 alias records.
  final String? websiteDomain,

  /// Website endpoint, if the bucket is configured with a website. If not, this will be an empty string.
  final String? websiteEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'bucket': ?bucket,
      'bucketDomainName': ?bucketDomainName,
      'bucketRegion': ?bucketRegion,
      'bucketRegionalDomainName': ?bucketRegionalDomainName,
      'hostedZoneId': ?hostedZoneId,
      'id': ?id,
      'region': ?region,
      'websiteDomain': ?websiteDomain,
      'websiteEndpoint': ?websiteEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      bucketDomainName: pulumi.decodeOptional(
        map['bucketDomainName'],
        pulumi.decodeString,
      ),
      bucketRegion: pulumi.decodeOptional(
        map['bucketRegion'],
        pulumi.decodeString,
      ),
      bucketRegionalDomainName: pulumi.decodeOptional(
        map['bucketRegionalDomainName'],
        pulumi.decodeString,
      ),
      hostedZoneId: pulumi.decodeOptional(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      websiteDomain: pulumi.decodeOptional(
        map['websiteDomain'],
        pulumi.decodeString,
      ),
      websiteEndpoint: pulumi.decodeOptional(
        map['websiteEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
