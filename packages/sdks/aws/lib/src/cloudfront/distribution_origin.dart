// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'distribution_origin_custom_header.dart';
import 'distribution_origin_custom_origin_config.dart';
import 'distribution_origin_origin_shield.dart';
import 'distribution_origin_s3_origin_config.dart';
import 'distribution_origin_vpc_origin_config.dart';

class const DistributionOrigin({
  /// Number of times that CloudFront attempts to connect to the origin. Must be between 1-3. Defaults to 3.
  final pulumi.Input<int?>? connectionAttempts,

  /// Number of seconds that CloudFront waits when trying to establish a connection to the origin. Must be between 1-10. Defaults to 10.
  final pulumi.Input<int?>? connectionTimeout,

  /// One or more sub-resources with `name` and `value` parameters that specify header data that will be sent to the origin (multiples allowed).
  final pulumi.Input<List<DistributionOriginCustomHeader>?>? customHeaders,

  /// The CloudFront custom origin configuration information. If an S3 origin is required, use `originAccessControlId` or `s3OriginConfig` instead.
  final pulumi.Input<DistributionOriginCustomOriginConfig?>? customOriginConfig,

  /// Domain name corresponding to the distribution. For example: `d604721fxaaqy9.cloudfront.net`.
  required final pulumi.Input<String> domainName,

  /// Unique identifier of a CloudFront origin access control for this origin.
  final pulumi.Input<String?>? originAccessControlId,
  required final pulumi.Input<String> originId,

  /// Optional element that causes CloudFront to request your content from a directory in your Amazon S3 bucket or your custom origin.
  final pulumi.Input<String?>? originPath,

  /// CloudFront Origin Shield configuration information. Using Origin Shield can help reduce the load on your origin. For more information, see [Using Origin Shield](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/origin-shield.html) in the Amazon CloudFront Developer Guide.
  final pulumi.Input<DistributionOriginOriginShield?>? originShield,

  /// Time (in seconds) that a request from CloudFront to the origin can stay open and wait for a response. Must be integer greater than or equal to the value of `originReadTimeout`. If omitted or explicitly set to `0`, no maximum value is enforced.
  final pulumi.Input<int?>? responseCompletionTimeout,

  /// CloudFront S3 origin configuration information. If a custom origin is required, use `customOriginConfig` instead.
  final pulumi.Input<DistributionOriginS3OriginConfig?>? s3OriginConfig,

  /// The VPC origin configuration.
  final pulumi.Input<DistributionOriginVpcOriginConfig?>? vpcOriginConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionAttempts': ?connectionAttempts,
      'connectionTimeout': ?connectionTimeout,
      'customHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<DistributionOriginCustomHeader>,
            List<Map<String, dynamic>>
          >(
            customHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  DistributionOriginCustomHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customOriginConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionOriginCustomOriginConfig,
            Map<String, dynamic>
          >(customOriginConfig, (value) => value.toMap()),
      'domainName': domainName,
      'originAccessControlId': ?originAccessControlId,
      'originId': originId,
      'originPath': ?originPath,
      'originShield':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionOriginOriginShield,
            Map<String, dynamic>
          >(originShield, (value) => value.toMap()),
      'responseCompletionTimeout': ?responseCompletionTimeout,
      's3OriginConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionOriginS3OriginConfig,
            Map<String, dynamic>
          >(s3OriginConfig, (value) => value.toMap()),
      'vpcOriginConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DistributionOriginVpcOriginConfig,
            Map<String, dynamic>
          >(vpcOriginConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionAttempts: pulumi.decodeOptionalInput(
        map['connectionAttempts'],
        pulumi.decodeInt,
      ),
      connectionTimeout: pulumi.decodeOptionalInput(
        map['connectionTimeout'],
        pulumi.decodeInt,
      ),
      customHeaders: pulumi.decodeOptionalInput(
        map['customHeaders'],
        (value) => pulumi.decodeObjectList(
          value,
          DistributionOriginCustomHeader.fromMap,
        ),
      ),
      customOriginConfig: pulumi.decodeOptionalObjectInput(
        map['customOriginConfig'],
        DistributionOriginCustomOriginConfig.fromMap,
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      originAccessControlId: pulumi.decodeOptionalInput(
        map['originAccessControlId'],
        pulumi.decodeString,
      ),
      originId: pulumi.decodeInput(map['originId'], pulumi.decodeString),
      originPath: pulumi.decodeOptionalInput(
        map['originPath'],
        pulumi.decodeString,
      ),
      originShield: pulumi.decodeOptionalObjectInput(
        map['originShield'],
        DistributionOriginOriginShield.fromMap,
      ),
      responseCompletionTimeout: pulumi.decodeOptionalInput(
        map['responseCompletionTimeout'],
        pulumi.decodeInt,
      ),
      s3OriginConfig: pulumi.decodeOptionalObjectInput(
        map['s3OriginConfig'],
        DistributionOriginS3OriginConfig.fromMap,
      ),
      vpcOriginConfig: pulumi.decodeOptionalObjectInput(
        map['vpcOriginConfig'],
        DistributionOriginVpcOriginConfig.fromMap,
      ),
    );
  }
}
