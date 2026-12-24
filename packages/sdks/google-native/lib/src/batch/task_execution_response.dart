// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// This Task Execution field includes detail information for task execution procedures, based on StatusEvent types.
class const TaskExecutionResponse({
  /// When task is completed as the status of FAILED or SUCCEEDED, exit code is for one task execution result, default is 0 as success.
  required final pulumi.Input<int> exitCode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'exitCode': exitCode};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exitCode: pulumi.decodeInput(map['exitCode'], pulumi.decodeInt),
    );
  }
}
