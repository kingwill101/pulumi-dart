// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_create_notebook_execution_job_request_notebook_execution_job.dart';

class const ScheduleCreateNotebookExecutionJobRequest({
  /// The NotebookExecutionJob to create.
  /// Structure is documented below.
  required final pulumi.Input<
    ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJob
  >
  notebookExecutionJob,

  /// (Output)
  /// User specified ID for the NotebookExecutionJob.
  final pulumi.Input<String?>? notebookExecutionJobId,

  /// The resource name of the Location to create the NotebookExecutionJob. Format: `projects/{project}/locations/{location}`
  final pulumi.Input<String?>? parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notebookExecutionJob':
          pulumi.Input.mapInputValue<
            ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJob,
            Map<String, dynamic>
          >(notebookExecutionJob, (value) => value.toMap()),
      'notebookExecutionJobId': ?notebookExecutionJobId,
      'parent': ?parent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notebookExecutionJob: pulumi.decodeObjectInput(
        map['notebookExecutionJob'],
        ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJob.fromMap,
      ),
      notebookExecutionJobId: pulumi.decodeOptionalInput(
        map['notebookExecutionJobId'],
        pulumi.decodeString,
      ),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
    );
  }
}
