// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_workflow_step_parallel_config_step_neptune_global_database_config_ungraceful.dart';

class const PlanWorkflowStepParallelConfigStepNeptuneGlobalDatabaseConfig({
  /// Behavior for global database operations.
  required final pulumi.Input<String> behavior,

  /// ARN of the cross-account role to assume.
  final pulumi.Input<String?>? crossAccountRole,

  /// External ID for cross-account role assumption.
  final pulumi.Input<String?>? externalId,

  /// Global cluster identifier.
  required final pulumi.Input<String> globalClusterIdentifier,

  /// Map of regions to database cluster ARNs.
  required final pulumi.Input<Map<String, String>> regionDatabaseClusterArns,

  /// Timeout in minutes.
  final pulumi.Input<int?>? timeoutMinutes,

  /// Ungraceful behavior configuration. See `workflow.step.neptune_global_database_config.ungraceful` Block for details.
  final pulumi.Input<
    List<
      PlanWorkflowStepParallelConfigStepNeptuneGlobalDatabaseConfigUngraceful
    >?
  >?
  ungracefuls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behavior': behavior,
      'crossAccountRole': ?crossAccountRole,
      'externalId': ?externalId,
      'globalClusterIdentifier': globalClusterIdentifier,
      'regionDatabaseClusterArns': regionDatabaseClusterArns,
      'timeoutMinutes': ?timeoutMinutes,
      'ungracefuls':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              PlanWorkflowStepParallelConfigStepNeptuneGlobalDatabaseConfigUngraceful
            >,
            List<Map<String, dynamic>>
          >(
            ungracefuls,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepParallelConfigStepNeptuneGlobalDatabaseConfigUngraceful,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behavior: pulumi.decodeInput(map['behavior'], pulumi.decodeString),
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
      regionDatabaseClusterArns: pulumi.decodeInput(
        map['regionDatabaseClusterArns'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeoutMinutes: pulumi.decodeOptionalInput(
        map['timeoutMinutes'],
        pulumi.decodeInt,
      ),
      ungracefuls: pulumi.decodeOptionalInput(
        map['ungracefuls'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepParallelConfigStepNeptuneGlobalDatabaseConfigUngraceful
              .fromMap,
        ),
      ),
    );
  }
}
