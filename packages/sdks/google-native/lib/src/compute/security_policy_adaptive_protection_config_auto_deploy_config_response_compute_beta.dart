// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration options for Adaptive Protection auto-deploy feature.
class const SecurityPolicyAdaptiveProtectionConfigAutoDeployConfigResponseComputeBeta({
  required final pulumi.Input<double> confidenceThreshold,
  required final pulumi.Input<int> expirationSec,
  required final pulumi.Input<double> impactedBaselineThreshold,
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
