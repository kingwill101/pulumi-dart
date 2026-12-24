// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_create_notebook_execution_job_request.dart';
import 'schedule_create_pipeline_job_request.dart';

/// {@template pulumi_colab_schedule_schedule_args_doc}
/// The set of arguments for Schedule.
/// {@endtemplate}
/// {@macro pulumi_colab_schedule_schedule_args_doc}
class const ScheduleArgs({
  /// Whether new scheduled runs can be queued when maxConcurrentRuns limit is reached. If set to true, new runs will be queued instead of skipped. Default to false.
  final pulumi.Input<bool?>? allowQueueing,

  /// Request for google_colab_notebook_execution.
  /// Structure is documented below.
  final pulumi.Input<ScheduleCreateNotebookExecutionJobRequest?>?
  createNotebookExecutionJobRequest,

  /// Request message for PipelineService.CreatePipelineJob.
  /// Structure is documented below.
  final pulumi.Input<ScheduleCreatePipelineJobRequest?>?
  createPipelineJobRequest,

  /// Cron schedule (https://en.wikipedia.org/wiki/Cron) to launch scheduled runs.
  required final pulumi.Input<String> cron,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Desired state of the Colab Schedule. Set this field to `ACTIVE` to start/resume the schedule, and `PAUSED` to pause the schedule.
  final pulumi.Input<String?>? desiredState,

  /// Required. The display name of the Schedule.
  required final pulumi.Input<String> displayName,

  /// Timestamp after which no new runs can be scheduled. If specified, the schedule will be completed when either endTime is reached or when scheduledRunCount &gt;= max_run_count. Must be in the RFC 3339 (https://www.ietf.org/rfc/rfc3339.txt) format.
  final pulumi.Input<String?>? endTime,

  /// The location for the resource: https://cloud.google.com/colab/docs/locations
  required final pulumi.Input<String> location,

  /// Specifies the maximum number of active runs that can be executed concurrently for this Schedule. This limits the number of runs that can be in a non-terminal state at the same time. Currently, this field is only supported for requests of type CreatePipelineJobRequest.
  final pulumi.Input<String?>? maxConcurrentActiveRunCount,

  /// Maximum number of runs that can be started concurrently for this Schedule. This is the limit for starting the scheduled requests and not the execution of the notebook execution jobs created by the requests.
  required final pulumi.Input<String> maxConcurrentRunCount,

  /// Maximum run count of the schedule. If specified, The schedule will be completed when either startedRunCount &gt;= maxRunCount or when endTime is reached. If not specified, new runs will keep getting scheduled until this Schedule is paused or deleted. Already scheduled runs will be allowed to complete. Unset if not specified.
  final pulumi.Input<String?>? maxRunCount,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The timestamp after which the first run can be scheduled. Defaults to the schedule creation time. Must be in the RFC 3339 (https://www.ietf.org/rfc/rfc3339.txt) format.
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowQueueing': ?allowQueueing,
      'createNotebookExecutionJobRequest':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleCreateNotebookExecutionJobRequest,
            Map<String, dynamic>
          >(createNotebookExecutionJobRequest, (value) => value.toMap()),
      'createPipelineJobRequest':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleCreatePipelineJobRequest,
            Map<String, dynamic>
          >(createPipelineJobRequest, (value) => value.toMap()),
      'cron': cron,
      'deletionPolicy': ?deletionPolicy,
      'desiredState': ?desiredState,
      'displayName': displayName,
      'endTime': ?endTime,
      'location': location,
      'maxConcurrentActiveRunCount': ?maxConcurrentActiveRunCount,
      'maxConcurrentRunCount': maxConcurrentRunCount,
      'maxRunCount': ?maxRunCount,
      'project': ?project,
      'startTime': ?startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowQueueing: pulumi.decodeOptionalInput(
        map['allowQueueing'],
        pulumi.decodeBool,
      ),
      createNotebookExecutionJobRequest: pulumi.decodeOptionalObjectInput(
        map['createNotebookExecutionJobRequest'],
        ScheduleCreateNotebookExecutionJobRequest.fromMap,
      ),
      createPipelineJobRequest: pulumi.decodeOptionalObjectInput(
        map['createPipelineJobRequest'],
        ScheduleCreatePipelineJobRequest.fromMap,
      ),
      cron: pulumi.decodeInput(map['cron'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      desiredState: pulumi.decodeOptionalInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      maxConcurrentActiveRunCount: pulumi.decodeOptionalInput(
        map['maxConcurrentActiveRunCount'],
        pulumi.decodeString,
      ),
      maxConcurrentRunCount: pulumi.decodeInput(
        map['maxConcurrentRunCount'],
        pulumi.decodeString,
      ),
      maxRunCount: pulumi.decodeOptionalInput(
        map['maxRunCount'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
