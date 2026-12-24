// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'multitenant_distribution_origin_custom_header.dart';
import 'multitenant_distribution_origin_custom_origin_config.dart';
import 'multitenant_distribution_origin_origin_shield.dart';
import 'multitenant_distribution_origin_vpc_origin_config.dart';

class const MultitenantDistributionOrigin({
  /// Number of times that CloudFront attempts to connect to the origin. Must be between 1-3. Default: 3.
  final pulumi.Input<int?>? connectionAttempts,

  /// Number of seconds that CloudFront waits when trying to establish a connection to the origin. Must be between 1-10. Default: 10.
  final pulumi.Input<int?>? connectionTimeout,

  /// One or more sub-resources with `name` and `value` parameters that specify header data that will be sent to the origin. See Custom Header below.
  final pulumi.Input<List<MultitenantDistributionOriginCustomHeader>?>?
  customHeaders,

  /// CloudFront origin access identity to associate with the origin. See Custom Origin Config below.
  final pulumi.Input<List<MultitenantDistributionOriginCustomOriginConfig>?>?
  customOriginConfigs,

  /// DNS domain name of either the S3 bucket, or web site of your custom origin.
  required final pulumi.Input<String> domainName,

  /// Identifier for the distribution.
  required final pulumi.Input<String> id,

  /// CloudFront origin access control identifier to associate with the origin.
  final pulumi.Input<String?>? originAccessControlId,

  /// Optional element that causes CloudFront to request your content from a directory in your Amazon S3 bucket or your custom origin.
  final pulumi.Input<String?>? originPath,

  /// CloudFront Origin Shield configuration information. See Origin Shield below.
  final pulumi.Input<List<MultitenantDistributionOriginOriginShield>?>?
  originShields,

  /// Number of seconds that CloudFront waits for a response after forwarding a request to the origin. Must be integer greater than or equal to the value of `originReadTimeout` in Custom Origin Config. If omitted, no maximum value is enforced.
  final pulumi.Input<int?>? responseCompletionTimeout,

  /// CloudFront VPC origin configuration. See VPC Origin Config below.
  final pulumi.Input<List<MultitenantDistributionOriginVpcOriginConfig>?>?
  vpcOriginConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionAttempts': ?connectionAttempts,
      'connectionTimeout': ?connectionTimeout,
      'customHeaders':
          ?pulumi.Input.mapOptionalInputValue<
            List<MultitenantDistributionOriginCustomHeader>,
            List<Map<String, dynamic>>
          >(
            customHeaders,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionOriginCustomHeader,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'customOriginConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<MultitenantDistributionOriginCustomOriginConfig>,
            List<Map<String, dynamic>>
          >(
            customOriginConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionOriginCustomOriginConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'domainName': domainName,
      'id': id,
      'originAccessControlId': ?originAccessControlId,
      'originPath': ?originPath,
      'originShields':
          ?pulumi.Input.mapOptionalInputValue<
            List<MultitenantDistributionOriginOriginShield>,
            List<Map<String, dynamic>>
          >(
            originShields,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionOriginOriginShield,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'responseCompletionTimeout': ?responseCompletionTimeout,
      'vpcOriginConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<MultitenantDistributionOriginVpcOriginConfig>,
            List<Map<String, dynamic>>
          >(
            vpcOriginConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  MultitenantDistributionOriginVpcOriginConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
          MultitenantDistributionOriginCustomHeader.fromMap,
        ),
      ),
      customOriginConfigs: pulumi.decodeOptionalInput(
        map['customOriginConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          MultitenantDistributionOriginCustomOriginConfig.fromMap,
        ),
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      originAccessControlId: pulumi.decodeOptionalInput(
        map['originAccessControlId'],
        pulumi.decodeString,
      ),
      originPath: pulumi.decodeOptionalInput(
        map['originPath'],
        pulumi.decodeString,
      ),
      originShields: pulumi.decodeOptionalInput(
        map['originShields'],
        (value) => pulumi.decodeObjectList(
          value,
          MultitenantDistributionOriginOriginShield.fromMap,
        ),
      ),
      responseCompletionTimeout: pulumi.decodeOptionalInput(
        map['responseCompletionTimeout'],
        pulumi.decodeInt,
      ),
      vpcOriginConfigs: pulumi.decodeOptionalInput(
        map['vpcOriginConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          MultitenantDistributionOriginVpcOriginConfig.fromMap,
        ),
      ),
    );
  }
}
