// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReplicationRecoveryPlanRecoveryGroupPostAction({
  /// The fabric location of runbook or script.
  required final pulumi.Input<String> fabricLocation,

  /// Directions of fail over.
  required final pulumi.Input<List<String>> failOverDirections,

  /// Types of fail over.
  required final pulumi.Input<List<String>> failOverTypes,

  /// Instructions of manual action.
  required final pulumi.Input<String> manualActionInstruction,

  /// The name of the Replication Plan.
  required final pulumi.Input<String> name,

  /// Id of runbook.
  required final pulumi.Input<String> runbookId,

  /// Path of action script.
  required final pulumi.Input<String> scriptPath,

  /// Type of the action detail.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricLocation': fabricLocation,
      'failOverDirections': failOverDirections,
      'failOverTypes': failOverTypes,
      'manualActionInstruction': manualActionInstruction,
      'name': name,
      'runbookId': runbookId,
      'scriptPath': scriptPath,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricLocation: pulumi.decodeInput(
        map['fabricLocation'],
        pulumi.decodeString,
      ),
      failOverDirections: pulumi.decodeInput(
        map['failOverDirections'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      failOverTypes: pulumi.decodeInput(
        map['failOverTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      manualActionInstruction: pulumi.decodeInput(
        map['manualActionInstruction'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      runbookId: pulumi.decodeInput(map['runbookId'], pulumi.decodeString),
      scriptPath: pulumi.decodeInput(map['scriptPath'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
