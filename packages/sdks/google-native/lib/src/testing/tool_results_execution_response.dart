// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a tool results execution resource. This has the results of a TestMatrix.
class const ToolResultsExecutionResponse({
  /// A tool results execution ID.
  required final pulumi.Input<String> executionId,

  /// A tool results history ID.
  required final pulumi.Input<String> historyId,

  /// The cloud project that owns the tool results execution.
  required final pulumi.Input<String> project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionId': executionId,
      'historyId': historyId,
      'project': project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionId: pulumi.decodeInput(map['executionId'], pulumi.decodeString),
      historyId: pulumi.decodeInput(map['historyId'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
    );
  }
}
