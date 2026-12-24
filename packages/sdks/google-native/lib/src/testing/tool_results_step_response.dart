// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a tool results step resource. This has the results of a TestExecution.
class const ToolResultsStepResponse({
  /// A tool results execution ID.
  required final pulumi.Input<String> executionId,

  /// A tool results history ID.
  required final pulumi.Input<String> historyId,

  /// The cloud project that owns the tool results step.
  required final pulumi.Input<String> project,

  /// A tool results step ID.
  required final pulumi.Input<String> stepId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionId': executionId,
      'historyId': historyId,
      'project': project,
      'stepId': stepId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionId: pulumi.decodeInput(map['executionId'], pulumi.decodeString),
      historyId: pulumi.decodeInput(map['historyId'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      stepId: pulumi.decodeInput(map['stepId'], pulumi.decodeString),
    );
  }
}
