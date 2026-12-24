// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_create_notebook_execution_job_request.dart';
import 'schedule_create_pipeline_job_request.dart';
import 'schedule_last_scheduled_run_response.dart';

/// Input properties used for looking up and filtering Schedule resources.
class const ScheduleState({
  /// Whether new scheduled runs can be queued when maxConcurrentRuns limit is reached. If set to true, new runs will be queued instead of skipped. Default to false.
  final pulumi.Input<bool?>? allowQueueing,

  /// Whether to backfill missed runs when the schedule is resumed from PAUSED state. If set to true, all missed runs will be scheduled. New runs will be scheduled after the backfill is complete. Default to false.
  final pulumi.Input<bool?>? catchUp,

  /// Request for google_colab_notebook_execution.
  /// Structure is documented below.
  final pulumi.Input<ScheduleCreateNotebookExecutionJobRequest?>?
  createNotebookExecutionJobRequest,

  /// Request message for PipelineService.CreatePipelineJob.
  /// Structure is documented below.
  final pulumi.Input<ScheduleCreatePipelineJobRequest?>?
  createPipelineJobRequest,

  /// Timestamp when this Schedule was created.
  final pulumi.Input<String?>? createTime,

  /// Cron schedule (https://en.wikipedia.org/wiki/Cron) to launch scheduled runs.
  final pulumi.Input<String?>? cron,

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
  final pulumi.Input<String?>? displayName,

  /// Timestamp after which no new runs can be scheduled. If specified, the schedule will be completed when either endTime is reached or when scheduledRunCount &gt;= max_run_count. Must be in the RFC 3339 (https://www.ietf.org/rfc/rfc3339.txt) format.
  final pulumi.Input<String?>? endTime,

  /// Timestamp when this Schedule was last paused. Unset if never paused.
  final pulumi.Input<String?>? lastPauseTime,

  /// Timestamp when this Schedule was last resumed. Unset if never resumed from pause.
  final pulumi.Input<String?>? lastResumeTime,

  /// Status of a scheduled run.
  /// Structure is documented below.
  final pulumi.Input<List<ScheduleLastScheduledRunResponse>?>?
  lastScheduledRunResponses,

  /// The location for the resource: https://cloud.google.com/colab/docs/locations
  final pulumi.Input<String?>? location,

  /// Specifies the maximum number of active runs that can be executed concurrently for this Schedule. This limits the number of runs that can be in a non-terminal state at the same time. Currently, this field is only supported for requests of type CreatePipelineJobRequest.
  final pulumi.Input<String?>? maxConcurrentActiveRunCount,

  /// Maximum number of runs that can be started concurrently for this Schedule. This is the limit for starting the scheduled requests and not the execution of the notebook execution jobs created by the requests.
  final pulumi.Input<String?>? maxConcurrentRunCount,

  /// Maximum run count of the schedule. If specified, The schedule will be completed when either startedRunCount &gt;= maxRunCount or when endTime is reached. If not specified, new runs will keep getting scheduled until this Schedule is paused or deleted. Already scheduled runs will be allowed to complete. Unset if not specified.
  final pulumi.Input<String?>? maxRunCount,

  /// The resource name of the Schedule
  final pulumi.Input<String?>? name,

  /// Timestamp when this Schedule should schedule the next run. Having a nextRunTime in the past means the runs are being started behind schedule.
  final pulumi.Input<String?>? nextRunTime,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The timestamp after which the first run can be scheduled. Defaults to the schedule creation time. Must be in the RFC 3339 (https://www.ietf.org/rfc/rfc3339.txt) format.
  final pulumi.Input<String?>? startTime,

  /// The number of runs started by this schedule.
  final pulumi.Input<String?>? startedRunCount,

  /// Output only. The state of the schedule.
  final pulumi.Input<String?>? state,

  /// Timestamp when this Schedule was updated.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowQueueing': ?allowQueueing,
      'catchUp': ?catchUp,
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
      'createTime': ?createTime,
      'cron': ?cron,
      'deletionPolicy': ?deletionPolicy,
      'desiredState': ?desiredState,
      'displayName': ?displayName,
      'endTime': ?endTime,
      'lastPauseTime': ?lastPauseTime,
      'lastResumeTime': ?lastResumeTime,
      'lastScheduledRunResponses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScheduleLastScheduledRunResponse>,
            List<Map<String, dynamic>>
          >(
            lastScheduledRunResponses,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduleLastScheduledRunResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'maxConcurrentActiveRunCount': ?maxConcurrentActiveRunCount,
      'maxConcurrentRunCount': ?maxConcurrentRunCount,
      'maxRunCount': ?maxRunCount,
      'name': ?name,
      'nextRunTime': ?nextRunTime,
      'project': ?project,
      'startTime': ?startTime,
      'startedRunCount': ?startedRunCount,
      'state': ?state,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowQueueing: pulumi.decodeOptionalInput(
        map['allowQueueing'],
        pulumi.decodeBool,
      ),
      catchUp: pulumi.decodeOptionalInput(map['catchUp'], pulumi.decodeBool),
      createNotebookExecutionJobRequest: pulumi.decodeOptionalObjectInput(
        map['createNotebookExecutionJobRequest'],
        ScheduleCreateNotebookExecutionJobRequest.fromMap,
      ),
      createPipelineJobRequest: pulumi.decodeOptionalObjectInput(
        map['createPipelineJobRequest'],
        ScheduleCreatePipelineJobRequest.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      cron: pulumi.decodeOptionalInput(map['cron'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      desiredState: pulumi.decodeOptionalInput(
        map['desiredState'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      lastPauseTime: pulumi.decodeOptionalInput(
        map['lastPauseTime'],
        pulumi.decodeString,
      ),
      lastResumeTime: pulumi.decodeOptionalInput(
        map['lastResumeTime'],
        pulumi.decodeString,
      ),
      lastScheduledRunResponses: pulumi.decodeOptionalInput(
        map['lastScheduledRunResponses'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduleLastScheduledRunResponse.fromMap,
        ),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maxConcurrentActiveRunCount: pulumi.decodeOptionalInput(
        map['maxConcurrentActiveRunCount'],
        pulumi.decodeString,
      ),
      maxConcurrentRunCount: pulumi.decodeOptionalInput(
        map['maxConcurrentRunCount'],
        pulumi.decodeString,
      ),
      maxRunCount: pulumi.decodeOptionalInput(
        map['maxRunCount'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nextRunTime: pulumi.decodeOptionalInput(
        map['nextRunTime'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      startedRunCount: pulumi.decodeOptionalInput(
        map['startedRunCount'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
