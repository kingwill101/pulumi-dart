// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_policy_adaptive_protection_config_layer7_ddos_defense_config_threshold_config_traffic_granularity_config.dart';

class const GetSecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfig({
  required final pulumi.Input<double> autoDeployConfidenceThreshold,
  required final pulumi.Input<int> autoDeployExpirationSec,
  required final pulumi.Input<double> autoDeployImpactedBaselineThreshold,
  required final pulumi.Input<double> autoDeployLoadThreshold,
  required final pulumi.Input<double> detectionAbsoluteQps,
  required final pulumi.Input<double> detectionLoadThreshold,
  required final pulumi.Input<double> detectionRelativeToBaselineQps,

  /// The name of the security policy. Provide either this or a `selfLink`.
  required final pulumi.Input<String> name,
  required final pulumi.Input<
    List<
      GetSecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfigTrafficGranularityConfig
    >
  >
  trafficGranularityConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeployConfidenceThreshold': autoDeployConfidenceThreshold,
      'autoDeployExpirationSec': autoDeployExpirationSec,
      'autoDeployImpactedBaselineThreshold':
          autoDeployImpactedBaselineThreshold,
      'autoDeployLoadThreshold': autoDeployLoadThreshold,
      'detectionAbsoluteQps': detectionAbsoluteQps,
      'detectionLoadThreshold': detectionLoadThreshold,
      'detectionRelativeToBaselineQps': detectionRelativeToBaselineQps,
      'name': name,
      'trafficGranularityConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetSecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfigTrafficGranularityConfig
            >,
            List<Map<String, dynamic>>
          >(
            trafficGranularityConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfigTrafficGranularityConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDeployConfidenceThreshold: pulumi.decodeInput(
        map['autoDeployConfidenceThreshold'],
        pulumi.decodeNumber,
      ),
      autoDeployExpirationSec: pulumi.decodeInput(
        map['autoDeployExpirationSec'],
        pulumi.decodeInt,
      ),
      autoDeployImpactedBaselineThreshold: pulumi.decodeInput(
        map['autoDeployImpactedBaselineThreshold'],
        pulumi.decodeNumber,
      ),
      autoDeployLoadThreshold: pulumi.decodeInput(
        map['autoDeployLoadThreshold'],
        pulumi.decodeNumber,
      ),
      detectionAbsoluteQps: pulumi.decodeInput(
        map['detectionAbsoluteQps'],
        pulumi.decodeNumber,
      ),
      detectionLoadThreshold: pulumi.decodeInput(
        map['detectionLoadThreshold'],
        pulumi.decodeNumber,
      ),
      detectionRelativeToBaselineQps: pulumi.decodeInput(
        map['detectionRelativeToBaselineQps'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      trafficGranularityConfigs: pulumi.decodeInput(
        map['trafficGranularityConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfigTrafficGranularityConfig
              .fromMap,
        ),
      ),
    );
  }
}
