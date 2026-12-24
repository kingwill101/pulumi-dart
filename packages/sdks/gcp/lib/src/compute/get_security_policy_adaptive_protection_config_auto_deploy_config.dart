// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecurityPolicyAdaptiveProtectionConfigAutoDeployConfig({
  /// Rules are only automatically deployed for alerts on potential attacks with confidence scores greater than this threshold.
  required final pulumi.Input<double> confidenceThreshold,

  /// Google Cloud Armor stops applying the action in the automatically deployed rule to an identified attacker after this duration. The rule continues to operate against new requests.
  required final pulumi.Input<int> expirationSec,

  /// Rules are only automatically deployed when the estimated impact to baseline traffic from the suggested mitigation is below this threshold.
  required final pulumi.Input<double> impactedBaselineThreshold,

  /// Identifies new attackers only when the load to the backend service that is under attack exceeds this threshold.
  required final pulumi.Input<double> loadThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceThreshold': confidenceThreshold,
      'expirationSec': expirationSec,
      'impactedBaselineThreshold': impactedBaselineThreshold,
      'loadThreshold': loadThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceThreshold: pulumi.decodeInput(
        map['confidenceThreshold'],
        pulumi.decodeNumber,
      ),
      expirationSec: pulumi.decodeInput(map['expirationSec'], pulumi.decodeInt),
      impactedBaselineThreshold: pulumi.decodeInput(
        map['impactedBaselineThreshold'],
        pulumi.decodeNumber,
      ),
      loadThreshold: pulumi.decodeInput(
        map['loadThreshold'],
        pulumi.decodeNumber,
      ),
    );
  }
}
