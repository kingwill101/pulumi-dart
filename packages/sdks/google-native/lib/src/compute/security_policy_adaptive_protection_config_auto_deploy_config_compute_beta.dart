// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration options for Adaptive Protection auto-deploy feature.
class const SecurityPolicyAdaptiveProtectionConfigAutoDeployConfigComputeBeta({
  final pulumi.Input<double?>? confidenceThreshold,
  final pulumi.Input<int?>? expirationSec,
  final pulumi.Input<double?>? impactedBaselineThreshold,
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
