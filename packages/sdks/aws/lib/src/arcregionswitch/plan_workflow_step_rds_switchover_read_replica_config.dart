// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_workflow_step_rds_switchover_read_replica_config_ungraceful.dart';

class const PlanWorkflowStepRdsSwitchoverReadReplicaConfig({
  /// ARN of the cross-account role to assume.
  final pulumi.Input<String?>? crossAccountRole,

  /// Map of regions to DB instance ARNs. Provide an ARN for each region in the plan.
  required final pulumi.Input<Map<String, String>> dbInstanceArnMap,

  /// External ID for cross-account role assumption.
  final pulumi.Input<String?>? externalId,

  /// Timeout in minutes.
  final pulumi.Input<int?>? timeoutMinutes,

  /// Ungraceful behavior configuration. See `workflow.step.rds_switchover_read_replica_config.ungraceful` Block for details.
  final pulumi.Input<PlanWorkflowStepRdsSwitchoverReadReplicaConfigUngraceful?>?
  ungraceful,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossAccountRole': ?crossAccountRole,
      'dbInstanceArnMap': dbInstanceArnMap,
      'externalId': ?externalId,
      'timeoutMinutes': ?timeoutMinutes,
      'ungraceful':
          ?pulumi.Input.mapOptionalInputValue<
            PlanWorkflowStepRdsSwitchoverReadReplicaConfigUngraceful,
            Map<String, dynamic>
          >(ungraceful, (value) => value.toMap()),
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
      ungraceful: pulumi.decodeOptionalObjectInput(
        map['ungraceful'],
        PlanWorkflowStepRdsSwitchoverReadReplicaConfigUngraceful.fromMap,
      ),
    );
  }
}
