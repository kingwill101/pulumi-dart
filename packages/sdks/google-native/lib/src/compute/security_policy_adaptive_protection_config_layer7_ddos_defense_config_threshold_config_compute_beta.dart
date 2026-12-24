// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfigComputeBeta({
  final pulumi.Input<double?>? autoDeployConfidenceThreshold,
  final pulumi.Input<int?>? autoDeployExpirationSec,
  final pulumi.Input<double?>? autoDeployImpactedBaselineThreshold,
  final pulumi.Input<double?>? autoDeployLoadThreshold,

  /// The name must be 1-63 characters long, and comply with RFC1035. The name must be unique within the security policy.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeployConfidenceThreshold': ?autoDeployConfidenceThreshold,
      'autoDeployExpirationSec': ?autoDeployExpirationSec,
      'autoDeployImpactedBaselineThreshold':
          ?autoDeployImpactedBaselineThreshold,
      'autoDeployLoadThreshold': ?autoDeployLoadThreshold,
      'name': ?name,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
