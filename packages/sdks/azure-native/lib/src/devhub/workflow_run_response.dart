// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkflowRunResponse({
  /// The timestamp of the last workflow run.
  required final pulumi.Input<String> lastRunAt,

  /// Describes if the workflow run succeeded.
  required final pulumi.Input<bool> succeeded,

  /// Describes the status of the workflow run
  final pulumi.Input<String?>? workflowRunStatus,

  /// URL to the run of the workflow.
  required final pulumi.Input<String> workflowRunURL,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastRunAt': lastRunAt,
      'succeeded': succeeded,
      'workflowRunStatus': ?workflowRunStatus,
      'workflowRunURL': workflowRunURL,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastRunAt: pulumi.decodeInput(map['lastRunAt'], pulumi.decodeString),
      succeeded: pulumi.decodeInput(map['succeeded'], pulumi.decodeBool),
      workflowRunStatus: pulumi.decodeOptionalInput(
        map['workflowRunStatus'],
        pulumi.decodeString,
      ),
      workflowRunURL: pulumi.decodeInput(
        map['workflowRunURL'],
        pulumi.decodeString,
      ),
    );
  }
}
