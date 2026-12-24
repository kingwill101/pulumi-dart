// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterAvailableUpgradeVersionResponse({
  /// The indicator of whether the control plane will be impacted during the upgrade.
  required final pulumi.Input<String> controlImpact,

  /// The expected duration needed for this upgrade.
  required final pulumi.Input<String> expectedDuration,

  /// The impact description including the specific details and release notes.
  required final pulumi.Input<String> impactDescription,

  /// The last date the version of the platform is supported.
  required final pulumi.Input<String> supportExpiryDate,

  /// The target version this cluster will be upgraded to.
  required final pulumi.Input<String> targetClusterVersion,

  /// The indicator of whether the workload will be impacted during the upgrade.
  required final pulumi.Input<String> workloadImpact,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'controlImpact': controlImpact,
      'expectedDuration': expectedDuration,
      'impactDescription': impactDescription,
      'supportExpiryDate': supportExpiryDate,
      'targetClusterVersion': targetClusterVersion,
      'workloadImpact': workloadImpact,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      controlImpact: pulumi.decodeInput(
        map['controlImpact'],
        pulumi.decodeString,
      ),
      expectedDuration: pulumi.decodeInput(
        map['expectedDuration'],
        pulumi.decodeString,
      ),
      impactDescription: pulumi.decodeInput(
        map['impactDescription'],
        pulumi.decodeString,
      ),
      supportExpiryDate: pulumi.decodeInput(
        map['supportExpiryDate'],
        pulumi.decodeString,
      ),
      targetClusterVersion: pulumi.decodeInput(
        map['targetClusterVersion'],
        pulumi.decodeString,
      ),
      workloadImpact: pulumi.decodeInput(
        map['workloadImpact'],
        pulumi.decodeString,
      ),
    );
  }
}
