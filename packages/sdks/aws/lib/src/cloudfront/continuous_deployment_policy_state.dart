// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'continuous_deployment_policy_staging_distribution_dns_names.dart';
import 'continuous_deployment_policy_traffic_config.dart';

/// Input properties used for looking up and filtering ContinuousDeploymentPolicy resources.
class const ContinuousDeploymentPolicyState({
  /// The continuous deployment policy ARN.
  final pulumi.Input<String?>? arn,

  /// Whether this continuous deployment policy is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Current version of the continuous distribution policy.
  final pulumi.Input<String?>? etag,

  /// Date and time the continuous deployment policy was last modified.
  final pulumi.Input<String?>? lastModifiedTime,

  /// CloudFront domain name of the staging distribution. See `stagingDistributionDnsNames`.
  final pulumi.Input<ContinuousDeploymentPolicyStagingDistributionDnsNames?>?
  stagingDistributionDnsNames,

  /// Parameters for routing production traffic from primary to staging distributions. See `trafficConfig`.
  final pulumi.Input<ContinuousDeploymentPolicyTrafficConfig?>? trafficConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'enabled': ?enabled,
      'etag': ?etag,
      'lastModifiedTime': ?lastModifiedTime,
      'stagingDistributionDnsNames':
          ?pulumi.Input.mapOptionalInputValue<
            ContinuousDeploymentPolicyStagingDistributionDnsNames,
            Map<String, dynamic>
          >(stagingDistributionDnsNames, (value) => value.toMap()),
      'trafficConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ContinuousDeploymentPolicyTrafficConfig,
            Map<String, dynamic>
          >(trafficConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      lastModifiedTime: pulumi.decodeOptionalInput(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      stagingDistributionDnsNames: pulumi.decodeOptionalObjectInput(
        map['stagingDistributionDnsNames'],
        ContinuousDeploymentPolicyStagingDistributionDnsNames.fromMap,
      ),
      trafficConfig: pulumi.decodeOptionalObjectInput(
        map['trafficConfig'],
        ContinuousDeploymentPolicyTrafficConfig.fromMap,
      ),
    );
  }
}
