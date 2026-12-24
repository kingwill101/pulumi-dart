// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfigResponseComputeBeta({
  required final pulumi.Input<double> autoDeployConfidenceThreshold,
  required final pulumi.Input<int> autoDeployExpirationSec,
  required final pulumi.Input<double> autoDeployImpactedBaselineThreshold,
  required final pulumi.Input<double> autoDeployLoadThreshold,

  /// The name must be 1-63 characters long, and comply with RFC1035. The name must be unique within the security policy.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeployConfidenceThreshold': autoDeployConfidenceThreshold,
      'autoDeployExpirationSec': autoDeployExpirationSec,
      'autoDeployImpactedBaselineThreshold':
          autoDeployImpactedBaselineThreshold,
      'autoDeployLoadThreshold': autoDeployLoadThreshold,
      'name': name,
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
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
