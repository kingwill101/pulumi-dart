// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanWorkflowStepParallelConfigStepAuroraProvisionedScalingConfig({
  /// ARN of the cross-account role to assume.
  final pulumi.Input<String?>? crossAccountRole,

  /// External ID for cross-account role assumption.
  final pulumi.Input<String?>? externalId,

  /// Global cluster identifier.
  required final pulumi.Input<String> globalClusterIdentifier,

  /// Map of regions to Aurora instance ARNs.
  required final pulumi.Input<Map<String, String>> instanceArns,

  /// Map of regions to database cluster ARNs.
  required final pulumi.Input<Map<String, String>> regionDatabaseClusterArns,

  /// Timeout in minutes.
  final pulumi.Input<int?>? timeoutMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossAccountRole': ?crossAccountRole,
      'externalId': ?externalId,
      'globalClusterIdentifier': globalClusterIdentifier,
      'instanceArns': instanceArns,
      'regionDatabaseClusterArns': regionDatabaseClusterArns,
      'timeoutMinutes': ?timeoutMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossAccountRole: pulumi.decodeOptionalInput(
        map['crossAccountRole'],
        pulumi.decodeString,
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      globalClusterIdentifier: pulumi.decodeInput(
        map['globalClusterIdentifier'],
        pulumi.decodeString,
      ),
      instanceArns: pulumi.decodeInput(
        map['instanceArns'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      regionDatabaseClusterArns: pulumi.decodeInput(
        map['regionDatabaseClusterArns'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeoutMinutes: pulumi.decodeOptionalInput(
        map['timeoutMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
