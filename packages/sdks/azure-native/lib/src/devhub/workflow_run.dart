// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowRun({
  /// Describes the status of the workflow run
  final pulumi.Input<dynamic>? workflowRunStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'workflowRunStatus': ?workflowRunStatus};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      workflowRunStatus: pulumi.decodeOptionalInput(
        map['workflowRunStatus'],
        (value) => value,
      ),
    );
  }
}
