// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_create_notebook_execution_job_request_notebook_execution_job_custom_environment_spec.dart';
import 'schedule_create_notebook_execution_job_request_notebook_execution_job_dataform_repository_source.dart';
import 'schedule_create_notebook_execution_job_request_notebook_execution_job_encryption_spec.dart';
import 'schedule_create_notebook_execution_job_request_notebook_execution_job_gcs_notebook_source.dart';

class const ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJob({
  /// (Output)
  /// Timestamp when this NotebookExecutionJob was created.
  final pulumi.Input<String?>? createTime,

  /// Compute configuration to use for an execution job.
  /// Structure is documented below.
  final pulumi.Input<
    ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobCustomEnvironmentSpec?
  >?
  customEnvironmentSpec,

  /// The Dataform Repository containing the input notebook.
  /// Structure is documented below.
  final pulumi.Input<
    ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobDataformRepositorySource?
  >?
  dataformRepositorySource,

  /// Required. The display name of the Notebook Execution.
  required final pulumi.Input<String> displayName,

  /// Represents a customer-managed encryption key specification that can be applied to a Vertex AI resource.
  /// Structure is documented below.
  final pulumi.Input<
    ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobEncryptionSpec?
  >?
  encryptionSpec,

  /// Max running time of the execution job in seconds (default 86400s / 24 hrs). A duration in seconds with up to nine fractional digits, ending with "s". Example: "3.5s".
  final pulumi.Input<String?>? executionTimeout,

  /// The user email to run the execution as.
  final pulumi.Input<String?>? executionUser,

  /// The Cloud Storage uri for the input notebook.
  /// Structure is documented below.
  final pulumi.Input<
    ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobGcsNotebookSource?
  >?
  gcsNotebookSource,

  /// The Cloud Storage location to upload the result to. Format:`gs://bucket-name`
  required final pulumi.Input<String> gcsOutputUri,

  /// (Output)
  /// Possible values: JOB_STATE_QUEUED JOB_STATE_PENDING JOB_STATE_RUNNING JOB_STATE_SUCCEEDED JOB_STATE_FAILED JOB_STATE_CANCELLING JOB_STATE_CANCELLED JOB_STATE_PAUSED JOB_STATE_EXPIRED JOB_STATE_UPDATING JOB_STATE_PARTIALLY_SUCCEEDED
  final pulumi.Input<String?>? jobState,

  /// The name of the kernel to use during notebook execution. If unset, the default kernel is used.
  final pulumi.Input<String?>? kernelName,

  /// The labels with user-defined metadata to organize NotebookExecutionJobs.
  final pulumi.Input<Map<String, String>?>? labels,

  /// (Output)
  /// The resource name of this NotebookExecutionJob. Format: `projects/{project_id}/locations/{location}/notebookExecutionJobs/{job_id}`
  final pulumi.Input<String?>? name,

  /// The NotebookRuntimeTemplate to source compute configuration from.
  final pulumi.Input<String?>? notebookRuntimeTemplateResourceName,

  /// (Output)
  /// The Schedule resource name if this job is triggered by one. Format: `projects/{project_id}/locations/{location}/schedules/{schedule_id}`
  final pulumi.Input<String?>? scheduleResourceName,

  /// The service account to run the execution as.
  final pulumi.Input<String?>? serviceAccount,

  /// (Output)
  /// Timestamp when this NotebookExecutionJob was most recently updated.
  final pulumi.Input<String?>? updateTime,

  /// Configuration for a Workbench Instances-based environment.
  final pulumi.Input<Map<String, dynamic>?>? workbenchRuntime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'customEnvironmentSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobCustomEnvironmentSpec,
            Map<String, dynamic>
          >(customEnvironmentSpec, (value) => value.toMap()),
      'dataformRepositorySource':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobDataformRepositorySource,
            Map<String, dynamic>
          >(dataformRepositorySource, (value) => value.toMap()),
      'displayName': displayName,
      'encryptionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobEncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'executionTimeout': ?executionTimeout,
      'executionUser': ?executionUser,
      'gcsNotebookSource':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobGcsNotebookSource,
            Map<String, dynamic>
          >(gcsNotebookSource, (value) => value.toMap()),
      'gcsOutputUri': gcsOutputUri,
      'jobState': ?jobState,
      'kernelName': ?kernelName,
      'labels': ?labels,
      'name': ?name,
      'notebookRuntimeTemplateResourceName':
          ?notebookRuntimeTemplateResourceName,
      'scheduleResourceName': ?scheduleResourceName,
      'serviceAccount': ?serviceAccount,
      'updateTime': ?updateTime,
      'workbenchRuntime': ?workbenchRuntime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      customEnvironmentSpec: pulumi.decodeOptionalObjectInput(
        map['customEnvironmentSpec'],
        ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobCustomEnvironmentSpec
            .fromMap,
      ),
      dataformRepositorySource: pulumi.decodeOptionalObjectInput(
        map['dataformRepositorySource'],
        ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobDataformRepositorySource
            .fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      encryptionSpec: pulumi.decodeOptionalObjectInput(
        map['encryptionSpec'],
        ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobEncryptionSpec
            .fromMap,
      ),
      executionTimeout: pulumi.decodeOptionalInput(
        map['executionTimeout'],
        pulumi.decodeString,
      ),
      executionUser: pulumi.decodeOptionalInput(
        map['executionUser'],
        pulumi.decodeString,
      ),
      gcsNotebookSource: pulumi.decodeOptionalObjectInput(
        map['gcsNotebookSource'],
        ScheduleCreateNotebookExecutionJobRequestNotebookExecutionJobGcsNotebookSource
            .fromMap,
      ),
      gcsOutputUri: pulumi.decodeInput(
        map['gcsOutputUri'],
        pulumi.decodeString,
      ),
      jobState: pulumi.decodeOptionalInput(
        map['jobState'],
        pulumi.decodeString,
      ),
      kernelName: pulumi.decodeOptionalInput(
        map['kernelName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notebookRuntimeTemplateResourceName: pulumi.decodeOptionalInput(
        map['notebookRuntimeTemplateResourceName'],
        pulumi.decodeString,
      ),
      scheduleResourceName: pulumi.decodeOptionalInput(
        map['scheduleResourceName'],
        pulumi.decodeString,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      workbenchRuntime: pulumi.decodeOptionalInput(
        map['workbenchRuntime'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
