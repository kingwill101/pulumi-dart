// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_binary_authorization.dart';
import 'job_condition.dart';
import 'job_latest_created_execution.dart';
import 'job_template.dart';
import 'job_terminal_condition.dart';

/// Input properties used for looking up and filtering Job resources.
class const JobState({
  /// Unstructured key value map that may be set by external tools to store and arbitrary metadata. They are not queryable and should be preserved when modifying objects.
  /// Cloud Run API v2 does not support annotations with `run.googleapis.com`, `cloud.googleapis.com`, `serving.knative.dev`, or `autoscaling.knative.dev` namespaces, and they will be rejected on new resources.
  /// All system annotations in v1 now have a corresponding field in v2 Job.
  /// This field follows Kubernetes annotations' namespacing, limits, and rules.
  /// **Note**: This field is non-authoritative, and will only manage the annotations present in your configuration.
  /// Please refer to the field `effectiveAnnotations` for all of the annotations present on the resource.
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Settings for the Binary Authorization feature.
  /// Structure is documented below.
  final pulumi.Input<JobBinaryAuthorization?>? binaryAuthorization,

  /// Arbitrary identifier for the API client.
  final pulumi.Input<String?>? client,

  /// Arbitrary version identifier for the API client.
  final pulumi.Input<String?>? clientVersion,

  /// The Conditions of all other associated sub-resources. They contain additional diagnostics information in case the Job does not reach its desired state. See comments in reconciling for additional information on `reconciliation` process in Cloud Run.
  /// Structure is documented below.
  final pulumi.Input<List<JobCondition>?>? conditions,

  /// (Output)
  /// Creation timestamp of the execution.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits. Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? createTime,

  /// Email address of the authenticated creator.
  final pulumi.Input<String?>? creator,

  /// The deletion time.
  final pulumi.Input<String?>? deleteTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Whether Terraform will be prevented from destroying the job. Defaults to true.
  /// When a`terraform destroy` or `pulumi up` would delete the job,
  /// the command will fail if this field is not set to false in Terraform state.
  /// When the field is set to true or unset in Terraform state, a `pulumi up`
  /// or `terraform destroy` that would delete the job will fail.
  /// When the field is set to false, deleting the job is allowed.
  final pulumi.Input<bool?>? deletionProtection,

  /// All of annotations (key/value pairs) present on the resource in GCP, including the annotations configured through Terraform, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveAnnotations,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// A system-generated fingerprint for this version of the resource. May be used to detect modification conflict during updates.
  final pulumi.Input<String?>? etag,

  /// Number of executions created for this job.
  final pulumi.Input<int?>? executionCount,

  /// For a deleted resource, the time after which it will be permanently deleted.
  final pulumi.Input<String?>? expireTime,

  /// (Optional, Beta)
  /// The functional type of the Job. Declares the primary purpose of the workload so that it can be
  /// registered with [Agent Platform](https://cloud.google.com/run/docs/ai/agent-platform-features).
  /// Once set, this field cannot be changed or unset.
  /// Jobs only support `FUNCTIONAL_TYPE_AGENT`; only Cloud Run services can be exposed as MCP servers.
  /// A Job with `FUNCTIONAL_TYPE_AGENT` must also set
  /// `template.template.workload_identity_config.identity_type` to `IDENTITY_TYPE_AGENT_IDENTITY`.
  /// Possible values are: `FUNCTIONAL_TYPE_AGENT`.
  final pulumi.Input<String?>? functionalType,

  /// A number that monotonically increases every time the user modifies the desired state.
  final pulumi.Input<String?>? generation,

  /// Unstructured key value map that can be used to organize and categorize objects. User-provided labels are shared with Google's billing system, so they can be used to filter, or break down billing charges by team, component,
  /// environment, state, etc. For more information, visit https://docs.cloud.google.com/resource-manager/docs/creating-managing-labels or https://cloud.google.com/run/docs/configuring/labels.
  /// Cloud Run API v2 does not support labels with `run.googleapis.com`, `cloud.googleapis.com`, `serving.knative.dev`, or `autoscaling.knative.dev` namespaces, and they will be rejected.
  /// All system labels in v1 now have a corresponding field in v2 Job.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Email address of the last authenticated modifier.
  final pulumi.Input<String?>? lastModifier,

  /// Name of the last created execution.
  /// Structure is documented below.
  final pulumi.Input<List<JobLatestCreatedExecution>?>? latestCreatedExecutions,

  /// The launch stage as defined by [Google Cloud Platform Launch Stages](https://cloud.google.com/products#product-launch-stages). Cloud Run supports ALPHA, BETA, and GA.
  /// If no value is specified, GA is assumed. Set the launch stage to a preview stage on input to allow use of preview features in that stage. On read (or output), describes whether the resource uses preview features.
  /// For example, if ALPHA is provided as input, but only BETA and GA-level features are used, this field will be BETA on output.
  /// Possible values are: `UNIMPLEMENTED`, `PRELAUNCH`, `EARLY_ACCESS`, `ALPHA`, `BETA`, `GA`, `DEPRECATED`.
  final pulumi.Input<String?>? launchStage,

  /// The location of the cloud run job
  final pulumi.Input<String?>? location,

  /// Name of the Job.
  final pulumi.Input<String?>? name,

  /// The generation of this Job. See comments in reconciling for additional information on reconciliation process in Cloud Run.
  final pulumi.Input<String?>? observedGeneration,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Returns true if the Job is currently being acted upon by the system to bring it into the desired state.
  /// When a new Job is created, or an existing one is updated, Cloud Run will asynchronously perform all necessary steps to bring the Job to the desired state. This process is called reconciliation. While reconciliation is in process, observedGeneration and latest_succeeded_execution, will have transient values that might mismatch the intended state: Once reconciliation is over (and this field is false), there are two possible outcomes: reconciliation succeeded and the state matches the Job, or there was an error, and reconciliation failed. This state can be found in terminalCondition.state.
  /// If reconciliation succeeded, the following fields will match: observedGeneration and generation, latestSucceededExecution and latestCreatedExecution.
  /// If reconciliation failed, observedGeneration and latestSucceededExecution will have the state of the last succeeded execution or empty for newly created Job. Additional information on the failure can be found in terminalCondition and conditions
  final pulumi.Input<bool?>? reconciling,

  /// A unique string used as a suffix creating a new execution upon job create or update. The Job will become ready when the execution is successfully completed.
  /// The sum of job name and token length must be fewer than 63 characters.
  final pulumi.Input<String?>? runExecutionToken,

  /// A unique string used as a suffix creating a new execution upon job create or update. The Job will become ready when the execution is successfully started.
  /// The sum of job name and token length must be fewer than 63 characters.
  final pulumi.Input<String?>? startExecutionToken,

  /// A map of resource manager tags.
  /// Resource manager tag keys and values have the same definition as resource manager tags.
  /// Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/{tag_value_id}.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The template used to create executions for this Job.
  /// Structure is documented below.
  final pulumi.Input<JobTemplate?>? template,

  /// The Condition of this Job, containing its readiness status, and detailed error information in case it did not reach the desired state
  /// Structure is documented below.
  final pulumi.Input<List<JobTerminalCondition>?>? terminalConditions,

  /// Server assigned unique identifier for the Execution. The value is a UUID4 string and guaranteed to remain unchanged until the resource is deleted.
  final pulumi.Input<String?>? uid,

  /// The last-modified time.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'binaryAuthorization':
          ?pulumi.Input.mapOptionalInputValue<
            JobBinaryAuthorization,
            Map<String, dynamic>
          >(binaryAuthorization, (value) => value.toMap()),
      'client': ?client,
      'clientVersion': ?clientVersion,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<JobCondition, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'createTime': ?createTime,
      'creator': ?creator,
      'deleteTime': ?deleteTime,
      'deletionPolicy': ?deletionPolicy,
      'deletionProtection': ?deletionProtection,
      'effectiveAnnotations': ?effectiveAnnotations,
      'effectiveLabels': ?effectiveLabels,
      'etag': ?etag,
      'executionCount': ?executionCount,
      'expireTime': ?expireTime,
      'functionalType': ?functionalType,
      'generation': ?generation,
      'labels': ?labels,
      'lastModifier': ?lastModifier,
      'latestCreatedExecutions':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobLatestCreatedExecution>,
            List<Map<String, dynamic>>
          >(
            latestCreatedExecutions,
            (value) =>
                pulumi.Input.encodeList<
                  JobLatestCreatedExecution,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'launchStage': ?launchStage,
      'location': ?location,
      'name': ?name,
      'observedGeneration': ?observedGeneration,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'reconciling': ?reconciling,
      'runExecutionToken': ?runExecutionToken,
      'startExecutionToken': ?startExecutionToken,
      'tags': ?tags,
      'template':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplate,
            Map<String, dynamic>
          >(template, (value) => value.toMap()),
      'terminalConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTerminalCondition>,
            List<Map<String, dynamic>>
          >(
            terminalConditions,
            (value) =>
                pulumi.Input.encodeList<
                  JobTerminalCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      binaryAuthorization: pulumi.decodeOptionalObjectInput(
        map['binaryAuthorization'],
        JobBinaryAuthorization.fromMap,
      ),
      client: pulumi.decodeOptionalInput(map['client'], pulumi.decodeString),
      clientVersion: pulumi.decodeOptionalInput(
        map['clientVersion'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, JobCondition.fromMap),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      creator: pulumi.decodeOptionalInput(map['creator'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptionalInput(
        map['deleteTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      deletionProtection: pulumi.decodeOptionalInput(
        map['deletionProtection'],
        pulumi.decodeBool,
      ),
      effectiveAnnotations: pulumi.decodeOptionalInput(
        map['effectiveAnnotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      executionCount: pulumi.decodeOptionalInput(
        map['executionCount'],
        pulumi.decodeInt,
      ),
      expireTime: pulumi.decodeOptionalInput(
        map['expireTime'],
        pulumi.decodeString,
      ),
      functionalType: pulumi.decodeOptionalInput(
        map['functionalType'],
        pulumi.decodeString,
      ),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastModifier: pulumi.decodeOptionalInput(
        map['lastModifier'],
        pulumi.decodeString,
      ),
      latestCreatedExecutions: pulumi.decodeOptionalInput(
        map['latestCreatedExecutions'],
        (value) =>
            pulumi.decodeObjectList(value, JobLatestCreatedExecution.fromMap),
      ),
      launchStage: pulumi.decodeOptionalInput(
        map['launchStage'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      observedGeneration: pulumi.decodeOptionalInput(
        map['observedGeneration'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reconciling: pulumi.decodeOptionalInput(
        map['reconciling'],
        pulumi.decodeBool,
      ),
      runExecutionToken: pulumi.decodeOptionalInput(
        map['runExecutionToken'],
        pulumi.decodeString,
      ),
      startExecutionToken: pulumi.decodeOptionalInput(
        map['startExecutionToken'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      template: pulumi.decodeOptionalObjectInput(
        map['template'],
        JobTemplate.fromMap,
      ),
      terminalConditions: pulumi.decodeOptionalInput(
        map['terminalConditions'],
        (value) => pulumi.decodeObjectList(value, JobTerminalCondition.fromMap),
      ),
      uid: pulumi.decodeOptionalInput(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
