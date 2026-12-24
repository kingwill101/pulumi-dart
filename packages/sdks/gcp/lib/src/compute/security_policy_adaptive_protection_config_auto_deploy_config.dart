// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityPolicyAdaptiveProtectionConfigAutoDeployConfig({
  /// Rules are only automatically deployed for alerts on potential attacks with confidence scores greater than this threshold.
  final pulumi.Input<double?>? confidenceThreshold,

  /// Google Cloud Armor stops applying the action in the automatically deployed rule to an identified attacker after this duration. The rule continues to operate against new requests.
  final pulumi.Input<int?>? expirationSec,

  /// Rules are only automatically deployed when the estimated impact to baseline traffic from the suggested mitigation is below this threshold.
  final pulumi.Input<double?>? impactedBaselineThreshold,

  /// Identifies new attackers only when the load to the backend service that is under attack exceeds this threshold.
  final pulumi.Input<double?>? loadThreshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceThreshold': ?confidenceThreshold,
      'expirationSec': ?expirationSec,
      'impactedBaselineThreshold': ?impactedBaselineThreshold,
      'loadThreshold': ?loadThreshold,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceThreshold: pulumi.decodeOptionalInput(
        map['confidenceThreshold'],
        pulumi.decodeNumber,
      ),
      expirationSec: pulumi.decodeOptionalInput(
        map['expirationSec'],
        pulumi.decodeInt,
      ),
      impactedBaselineThreshold: pulumi.decodeOptionalInput(
        map['impactedBaselineThreshold'],
        pulumi.decodeNumber,
      ),
      loadThreshold: pulumi.decodeOptionalInput(
        map['loadThreshold'],
        pulumi.decodeNumber,
      ),
    );
  }
}
