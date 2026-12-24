// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReplicationRecoveryPlanFailoverRecoveryGroupPostAction({
  /// The fabric location of runbook or script. Possible values are `Primary` and `Recovery`. It must not be specified when `type` is `ManualActionDetails`.
  ///
  /// &gt; **Note:** This is required when `type` is set to `AutomationRunbookActionDetails` or `ScriptActionDetails`.
  final pulumi.Input<String?>? fabricLocation,

  /// Directions of fail over. Possible values are `PrimaryToRecovery` and `RecoveryToPrimary`
  required final pulumi.Input<List<String>> failOverDirections,

  /// Types of fail over. Possible values are `TestFailover`, `PlannedFailover` and `UnplannedFailover`
  required final pulumi.Input<List<String>> failOverTypes,

  /// Instructions of manual action.
  ///
  /// &gt; **Note:** This property is required when `type` is set to `ManualActionDetails`.
  final pulumi.Input<String?>? manualActionInstruction,

  /// The name of the Replication Plan. The name can contain only letters, numbers, and hyphens. It should start with a letter and end with a letter or a number. Can be a maximum of 63 characters. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,

  /// Id of runbook.
  ///
  /// &gt; **Note:** This property is required when `type` is set to `AutomationRunbookActionDetails`.
  final pulumi.Input<String?>? runbookId,

  /// Path of action script.
  ///
  /// &gt; **Note:** This property is required when `type` is set to `ScriptActionDetails`.
  final pulumi.Input<String?>? scriptPath,

  /// Type of the action detail. Possible values are `AutomationRunbookActionDetails`, `ManualActionDetails` and `ScriptActionDetails`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricLocation': ?fabricLocation,
      'failOverDirections': failOverDirections,
      'failOverTypes': failOverTypes,
      'manualActionInstruction': ?manualActionInstruction,
      'name': name,
      'runbookId': ?runbookId,
      'scriptPath': ?scriptPath,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricLocation: pulumi.decodeOptionalInput(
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
      manualActionInstruction: pulumi.decodeOptionalInput(
        map['manualActionInstruction'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      runbookId: pulumi.decodeOptionalInput(
        map['runbookId'],
        pulumi.decodeString,
      ),
      scriptPath: pulumi.decodeOptionalInput(
        map['scriptPath'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
