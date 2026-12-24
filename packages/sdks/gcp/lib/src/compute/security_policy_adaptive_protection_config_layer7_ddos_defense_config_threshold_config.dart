// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_adaptive_protection_config_layer7_ddos_defense_config_threshold_config_traffic_granularity_config.dart';

class const SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfig({
  /// Confidence threshold above which Adaptive Protection's auto-deploy takes actions.
  final pulumi.Input<double?>? autoDeployConfidenceThreshold,

  /// Duration over which Adaptive Protection's auto-deployed actions last.
  final pulumi.Input<int?>? autoDeployExpirationSec,

  /// Impacted baseline threshold below which Adaptive Protection's auto-deploy takes actions.
  final pulumi.Input<double?>? autoDeployImpactedBaselineThreshold,

  /// Load threshold above which Adaptive Protection automatically deploy threshold based on the backend load threshold and detect a new rule during an alerted attack.
  final pulumi.Input<double?>? autoDeployLoadThreshold,

  /// Detection threshold based on absolute QPS.
  final pulumi.Input<double?>? detectionAbsoluteQps,

  /// Detection threshold based on the backend service's load.
  final pulumi.Input<double?>? detectionLoadThreshold,

  /// Detection threshold based on QPS relative to the average of baseline traffic.
  final pulumi.Input<double?>? detectionRelativeToBaselineQps,

  /// The name of config. The name must be 1-63 characters long, and comply with RFC1035. The name must be unique within the security policy.
  required final pulumi.Input<String> name,

  /// Configuration options for enabling Adaptive Protection to work on the specified service granularity. Structure is documented below.
  final pulumi.Input<
    List<
      SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfigTrafficGranularityConfig
    >?
  >?
  trafficGranularityConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeployConfidenceThreshold': ?autoDeployConfidenceThreshold,
      'autoDeployExpirationSec': ?autoDeployExpirationSec,
      'autoDeployImpactedBaselineThreshold':
          ?autoDeployImpactedBaselineThreshold,
      'autoDeployLoadThreshold': ?autoDeployLoadThreshold,
      'detectionAbsoluteQps': ?detectionAbsoluteQps,
      'detectionLoadThreshold': ?detectionLoadThreshold,
      'detectionRelativeToBaselineQps': ?detectionRelativeToBaselineQps,
      'name': name,
      'trafficGranularityConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfigTrafficGranularityConfig
            >,
            List<Map<String, dynamic>>
          >(
            trafficGranularityConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfigTrafficGranularityConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDeployConfidenceThreshold: pulumi.decodeOptionalInput(
        map['autoDeployConfidenceThreshold'],
        pulumi.decodeNumber,
      ),
      autoDeployExpirationSec: pulumi.decodeOptionalInput(
        map['autoDeployExpirationSec'],
        pulumi.decodeInt,
      ),
      autoDeployImpactedBaselineThreshold: pulumi.decodeOptionalInput(
        map['autoDeployImpactedBaselineThreshold'],
        pulumi.decodeNumber,
      ),
      autoDeployLoadThreshold: pulumi.decodeOptionalInput(
        map['autoDeployLoadThreshold'],
        pulumi.decodeNumber,
      ),
      detectionAbsoluteQps: pulumi.decodeOptionalInput(
        map['detectionAbsoluteQps'],
        pulumi.decodeNumber,
      ),
      detectionLoadThreshold: pulumi.decodeOptionalInput(
        map['detectionLoadThreshold'],
        pulumi.decodeNumber,
      ),
      detectionRelativeToBaselineQps: pulumi.decodeOptionalInput(
        map['detectionRelativeToBaselineQps'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      trafficGranularityConfigs: pulumi.decodeOptionalInput(
        map['trafficGranularityConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfigTrafficGranularityConfig
              .fromMap,
        ),
      ),
    );
  }
}
