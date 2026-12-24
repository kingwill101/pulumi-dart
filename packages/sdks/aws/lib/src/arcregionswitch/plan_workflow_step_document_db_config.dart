// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'plan_workflow_step_document_db_config_ungraceful.dart';

class const PlanWorkflowStepDocumentDbConfig({
  /// Behavior for global cluster operations. Valid values: `switchoverOnly`, `failover`.
  required final pulumi.Input<String> behavior,

  /// ARN of the cross-account role to assume.
  final pulumi.Input<String?>? crossAccountRole,

  /// List of DocumentDB cluster ARNs.
  required final pulumi.Input<List<String>> databaseClusterArns,

  /// External ID for cross-account role assumption.
  final pulumi.Input<String?>? externalId,

  /// Global cluster identifier.
  required final pulumi.Input<String> globalClusterIdentifier,

  /// Timeout in minutes.
  final pulumi.Input<int?>? timeoutMinutes,

  /// Ungraceful behavior configuration. See `workflow.step.document_db_config.ungraceful` Block for details.
  final pulumi.Input<List<PlanWorkflowStepDocumentDbConfigUngraceful>?>?
  ungracefuls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behavior': behavior,
      'crossAccountRole': ?crossAccountRole,
      'databaseClusterArns': databaseClusterArns,
      'externalId': ?externalId,
      'globalClusterIdentifier': globalClusterIdentifier,
      'timeoutMinutes': ?timeoutMinutes,
      'ungracefuls':
          ?pulumi.Input.mapOptionalInputValue<
            List<PlanWorkflowStepDocumentDbConfigUngraceful>,
            List<Map<String, dynamic>>
          >(
            ungracefuls,
            (value) =>
                pulumi.Input.encodeList<
                  PlanWorkflowStepDocumentDbConfigUngraceful,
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
      databaseClusterArns: pulumi.decodeInput(
        map['databaseClusterArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      globalClusterIdentifier: pulumi.decodeInput(
        map['globalClusterIdentifier'],
        pulumi.decodeString,
      ),
      timeoutMinutes: pulumi.decodeOptionalInput(
        map['timeoutMinutes'],
        pulumi.decodeInt,
      ),
      ungracefuls: pulumi.decodeOptionalInput(
        map['ungracefuls'],
        (value) => pulumi.decodeObjectList(
          value,
          PlanWorkflowStepDocumentDbConfigUngraceful.fromMap,
        ),
      ),
    );
  }
}
