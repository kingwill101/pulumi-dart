// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_response.dart';
import 'execution_stage_state_response.dart';
import 'job_execution_info_response.dart';
import 'job_metadata_response.dart';
import 'pipeline_description_response.dart';
import 'runtime_updatable_params_response.dart';
import 'step_response.dart';

/// Result data returned by getJob.
class const GetJobResult({
  /// The client's unique identifier of the job, re-used across retried attempts. If this field is set, the service will ensure its uniqueness. The request to create a job will fail if the service has knowledge of a previously submitted job with the same client's ID and job name. The caller may use this field to ensure idempotence of job creation across retried attempts to create a job. By default, the field is empty and, in that case, the service ignores it.
  final String? clientRequestId,

  /// The timestamp when the job was initially created. Immutable and set by the Cloud Dataflow service.
  final String? createTime,

  /// If this is specified, the job's initial state is populated from the given snapshot.
  final String? createdFromSnapshotId,

  /// The current state of the job. Jobs are created in the `JOB_STATE_STOPPED` state unless otherwise specified. A job in the `JOB_STATE_RUNNING` state may asynchronously enter a terminal state. After a job has reached a terminal state, no further state updates may be made. This field may be mutated by the Cloud Dataflow service; callers cannot mutate it.
  final String? currentState,

  /// The timestamp associated with the current state.
  final String? currentStateTime,

  /// The environment for the job.
  final EnvironmentResponse? environment,

  /// Deprecated.
  final JobExecutionInfoResponse? executionInfo,

  /// This field is populated by the Dataflow service to support filtering jobs by the metadata values provided here. Populated for ListJobs and all GetJob views SUMMARY and higher.
  final JobMetadataResponse? jobMetadata,

  /// User-defined labels for this job. The labels map can contain no more than 64 entries. Entries of the labels map are UTF8 strings that comply with the following restrictions: * Keys must conform to regexp: \p{Ll}\p{Lo}{0,62} * Values must conform to regexp: [\p{Ll}\p{Lo}\p{N}_-]{0,63} * Both keys and values are additionally constrained to be &lt;= 128 bytes in size.
  final Map<String, String>? labels,

  /// The [regional endpoint] (https://cloud.google.com/dataflow/docs/concepts/regional-endpoints) that contains this job.
  final String? location,

  /// The user-specified Cloud Dataflow job name. Only one Job with a given name can exist in a project within one region at any given time. Jobs in different regions can have the same name. If a caller attempts to create a Job with the same name as an already-existing Job, the attempt returns the existing Job. The name must match the regular expression `[a-z]([-a-z0-9]{0,1022}[a-z0-9])?`
  final String? name,

  /// Preliminary field: The format of this data may change at any time. A description of the user pipeline and stages through which it is executed. Created by Cloud Dataflow service. Only retrieved with JOB_VIEW_DESCRIPTION or JOB_VIEW_ALL.
  final PipelineDescriptionResponse? pipelineDescription,

  /// The ID of the Cloud Platform project that the job belongs to.
  final String? project,

  /// If this job is an update of an existing job, this field is the job ID of the job it replaced. When sending a `CreateJobRequest`, you can update a job by specifying it here. The job named here is stopped, and its intermediate state is transferred to this job.
  final String? replaceJobId,

  /// If another job is an update of this job (and thus, this job is in `JOB_STATE_UPDATED`), this field contains the ID of that job.
  final String? replacedByJobId,

  /// The job's requested state. Applies to `UpdateJob` requests. Set `requested_state` with `UpdateJob` requests to switch between the states `JOB_STATE_STOPPED` and `JOB_STATE_RUNNING`. You can also use `UpdateJob` requests to change a job's state from `JOB_STATE_RUNNING` to `JOB_STATE_CANCELLED`, `JOB_STATE_DONE`, or `JOB_STATE_DRAINED`. These states irrevocably terminate the job if it hasn't already reached a terminal state. This field has no effect on `CreateJob` requests.
  final String? requestedState,

  /// This field may ONLY be modified at runtime using the projects.jobs.update method to adjust job behavior. This field has no effect when specified at job creation.
  final RuntimeUpdatableParamsResponse? runtimeUpdatableParams,

  /// Reserved for future use. This field is set only in responses from the server; it is ignored if it is set in any requests.
  final bool? satisfiesPzi,

  /// Reserved for future use. This field is set only in responses from the server; it is ignored if it is set in any requests.
  final bool? satisfiesPzs,

  /// This field may be mutated by the Cloud Dataflow service; callers cannot mutate it.
  final List<ExecutionStageStateResponse>? stageStates,

  /// The timestamp when the job was started (transitioned to JOB_STATE_PENDING). Flexible resource scheduling jobs are started with some delay after job creation, so start_time is unset before start and is updated when the job is started by the Cloud Dataflow service. For other jobs, start_time always equals to create_time and is immutable and set by the Cloud Dataflow service.
  final String? startTime,

  /// Exactly one of step or steps_location should be specified. The top-level steps that constitute the entire job. Only retrieved with JOB_VIEW_ALL.
  final List<StepResponse>? steps,

  /// The Cloud Storage location where the steps are stored.
  final String? stepsLocation,

  /// A set of files the system should be aware of that are used for temporary storage. These temporary files will be removed on job completion. No duplicates are allowed. No file patterns are supported. The supported files are: Google Cloud Storage: storage.googleapis.com/{bucket}/{object} bucket.storage.googleapis.com/{object}
  final List<String>? tempFiles,

  /// The map of transform name prefixes of the job to be replaced to the corresponding name prefixes of the new job.
  final Map<String, String>? transformNameMapping,

  /// The type of Cloud Dataflow job.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientRequestId': ?clientRequestId,
      'createTime': ?createTime,
      'createdFromSnapshotId': ?createdFromSnapshotId,
      'currentState': ?currentState,
      'currentStateTime': ?currentStateTime,
      'environment': ?environment?.toMap(),
      'executionInfo': ?executionInfo?.toMap(),
      'jobMetadata': ?jobMetadata?.toMap(),
      'labels': ?labels,
      'location': ?location,
      'name': ?name,
      'pipelineDescription': ?pipelineDescription?.toMap(),
      'project': ?project,
      'replaceJobId': ?replaceJobId,
      'replacedByJobId': ?replacedByJobId,
      'requestedState': ?requestedState,
      'runtimeUpdatableParams': ?runtimeUpdatableParams?.toMap(),
      'satisfiesPzi': ?satisfiesPzi,
      'satisfiesPzs': ?satisfiesPzs,
      'stageStates': ?switch (stageStates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ExecutionStageStateResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'startTime': ?startTime,
      'steps': ?switch (steps) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<StepResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'stepsLocation': ?stepsLocation,
      'tempFiles': ?tempFiles,
      'transformNameMapping': ?transformNameMapping,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientRequestId: pulumi.decodeOptional(
        map['clientRequestId'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      createdFromSnapshotId: pulumi.decodeOptional(
        map['createdFromSnapshotId'],
        pulumi.decodeString,
      ),
      currentState: pulumi.decodeOptional(
        map['currentState'],
        pulumi.decodeString,
      ),
      currentStateTime: pulumi.decodeOptional(
        map['currentStateTime'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeNullableObject(
        map['environment'],
        EnvironmentResponse.fromMap,
      ),
      executionInfo: pulumi.decodeNullableObject(
        map['executionInfo'],
        JobExecutionInfoResponse.fromMap,
      ),
      jobMetadata: pulumi.decodeNullableObject(
        map['jobMetadata'],
        JobMetadataResponse.fromMap,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pipelineDescription: pulumi.decodeNullableObject(
        map['pipelineDescription'],
        PipelineDescriptionResponse.fromMap,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      replaceJobId: pulumi.decodeOptional(
        map['replaceJobId'],
        pulumi.decodeString,
      ),
      replacedByJobId: pulumi.decodeOptional(
        map['replacedByJobId'],
        pulumi.decodeString,
      ),
      requestedState: pulumi.decodeOptional(
        map['requestedState'],
        pulumi.decodeString,
      ),
      runtimeUpdatableParams: pulumi.decodeNullableObject(
        map['runtimeUpdatableParams'],
        RuntimeUpdatableParamsResponse.fromMap,
      ),
      satisfiesPzi: pulumi.decodeOptional(
        map['satisfiesPzi'],
        pulumi.decodeBool,
      ),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      stageStates: pulumi.decodeOptional(
        map['stageStates'],
        (value) =>
            pulumi.decodeObjectList(value, ExecutionStageStateResponse.fromMap),
      ),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      steps: pulumi.decodeOptional(
        map['steps'],
        (value) => pulumi.decodeObjectList(value, StepResponse.fromMap),
      ),
      stepsLocation: pulumi.decodeOptional(
        map['stepsLocation'],
        pulumi.decodeString,
      ),
      tempFiles: pulumi.decodeOptional(
        map['tempFiles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      transformNameMapping: pulumi.decodeOptional(
        map['transformNameMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
