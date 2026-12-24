// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents the Compliance Status of this workload
class const GoogleCloudAssuredworkloadsV1beta1WorkloadComplianceStatusResponse({
  /// Number of current resource violations which are not acknowledged.
  required final pulumi.Input<int> acknowledgedResourceViolationCount,

  /// Number of current orgPolicy violations which are acknowledged.
  required final pulumi.Input<int> acknowledgedViolationCount,

  /// Number of current resource violations which are acknowledged.
  required final pulumi.Input<int> activeResourceViolationCount,

  /// Number of current orgPolicy violations which are not acknowledged.
  required final pulumi.Input<int> activeViolationCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acknowledgedResourceViolationCount': acknowledgedResourceViolationCount,
      'acknowledgedViolationCount': acknowledgedViolationCount,
      'activeResourceViolationCount': activeResourceViolationCount,
      'activeViolationCount': activeViolationCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acknowledgedResourceViolationCount: pulumi.decodeInput(
        map['acknowledgedResourceViolationCount'],
        pulumi.decodeInt,
      ),
      acknowledgedViolationCount: pulumi.decodeInput(
        map['acknowledgedViolationCount'],
        pulumi.decodeInt,
      ),
      activeResourceViolationCount: pulumi.decodeInput(
        map['activeResourceViolationCount'],
        pulumi.decodeInt,
      ),
      activeViolationCount: pulumi.decodeInput(
        map['activeViolationCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
