// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanWorkflowStepParallelConfigStepRdsCreateCrossRegionReadReplicaConfig({
  /// ARN of the cross-account role to assume.
  final pulumi.Input<String?>? crossAccountRole,

  /// Map of regions to DB instance ARNs. Provide an ARN for each region in the plan.
  required final pulumi.Input<Map<String, String>> dbInstanceArnMap,

  /// External ID for cross-account role assumption.
  final pulumi.Input<String?>? externalId,

  /// Timeout in minutes.
  final pulumi.Input<int?>? timeoutMinutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossAccountRole': ?crossAccountRole,
      'dbInstanceArnMap': dbInstanceArnMap,
      'externalId': ?externalId,
      'timeoutMinutes': ?timeoutMinutes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossAccountRole: pulumi.decodeOptionalInput(
        map['crossAccountRole'],
        pulumi.decodeString,
      ),
      dbInstanceArnMap: pulumi.decodeInput(
        map['dbInstanceArnMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      timeoutMinutes: pulumi.decodeOptionalInput(
        map['timeoutMinutes'],
        pulumi.decodeInt,
      ),
    );
  }
}
