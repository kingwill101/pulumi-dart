// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Reference to an Execution. Use /Executions.GetExecution with the given name to get full execution including the latest status.
class const GoogleCloudRunV2ExecutionReferenceResponse({
  /// Creation timestamp of the execution.
  required final pulumi.Input<String> completionTime,

  /// Creation timestamp of the execution.
  required final pulumi.Input<String> createTime,

  /// Name of the execution.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completionTime': completionTime,
      'createTime': createTime,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completionTime: pulumi.decodeInput(
        map['completionTime'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
