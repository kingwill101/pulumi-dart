// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'continuous_deployment_policy_staging_distribution_dns_names.dart';
import 'continuous_deployment_policy_traffic_config.dart';

/// {@template pulumi_cloudfront_continuous_deployment_policy_continuous_deployment_policy_args_doc}
/// The set of arguments for ContinuousDeploymentPolicy.
/// {@endtemplate}
/// {@macro pulumi_cloudfront_continuous_deployment_policy_continuous_deployment_policy_args_doc}
class const ContinuousDeploymentPolicyArgs({
  /// Whether this continuous deployment policy is enabled.
  required final pulumi.Input<bool> enabled,

  /// CloudFront domain name of the staging distribution. See `stagingDistributionDnsNames`.
  required final pulumi.Input<
    ContinuousDeploymentPolicyStagingDistributionDnsNames
  >
  stagingDistributionDnsNames,

  /// Parameters for routing production traffic from primary to staging distributions. See `trafficConfig`.
  final pulumi.Input<ContinuousDeploymentPolicyTrafficConfig?>? trafficConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'stagingDistributionDnsNames':
          pulumi.Input.mapInputValue<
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
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      stagingDistributionDnsNames: pulumi.decodeObjectInput(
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
