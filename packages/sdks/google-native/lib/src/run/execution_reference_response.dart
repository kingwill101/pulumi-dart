// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Reference to an Execution. Use /Executions.GetExecution with the given name to get full execution including the latest status.
class const ExecutionReferenceResponse({
  /// Optional. Completion timestamp of the execution.
  required final pulumi.Input<String> completionTimestamp,

  /// Optional. Creation timestamp of the execution.
  required final pulumi.Input<String> creationTimestamp,

  /// Optional. Name of the execution.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completionTimestamp': completionTimestamp,
      'creationTimestamp': creationTimestamp,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completionTimestamp: pulumi.decodeInput(
        map['completionTimestamp'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeInput(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
