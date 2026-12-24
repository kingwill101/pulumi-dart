// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_run_v2_binary_authorization_response.dart';
import 'google_cloud_run_v2_condition_response.dart';
import 'google_cloud_run_v2_execution_reference_response.dart';
import 'google_cloud_run_v2_execution_template_response.dart';

/// Result data returned by getJob.
class const GetJobRunV2Result({
  /// Unstructured key value map that may be set by external tools to store and arbitrary metadata. They are not queryable and should be preserved when modifying objects. Cloud Run API v2 does not support annotations with `run.googleapis.com`, `cloud.googleapis.com`, `serving.knative.dev`, or `autoscaling.knative.dev` namespaces, and they will be rejected on new resources. All system annotations in v1 now have a corresponding field in v2 Job. This field follows Kubernetes annotations' namespacing, limits, and rules.
  final Map<String, String>? annotations,

  /// Settings for the Binary Authorization feature.
  final GoogleCloudRunV2BinaryAuthorizationResponse? binaryAuthorization,

  /// Arbitrary identifier for the API client.
  final String? client,

  /// Arbitrary version identifier for the API client.
  final String? clientVersion,

  /// The Conditions of all other associated sub-resources. They contain additional diagnostics information in case the Job does not reach its desired state. See comments in `reconciling` for additional information on reconciliation process in Cloud Run.
  final List<GoogleCloudRunV2ConditionResponse>? conditions,

  /// The creation time.
  final String? createTime,

  /// Email address of the authenticated creator.
  final String? creator,

  /// The deletion time.
  final String? deleteTime,

  /// A system-generated fingerprint for this version of the resource. May be used to detect modification conflict during updates.
  final String? etag,

  /// Number of executions created for this job.
  final int? executionCount,

  /// For a deleted resource, the time after which it will be permamently deleted.
  final String? expireTime,

  /// A number that monotonically increases every time the user modifies the desired state.
  final String? generation,

  /// Unstructured key value map that can be used to organize and categorize objects. User-provided labels are shared with Google's billing system, so they can be used to filter, or break down billing charges by team, component, environment, state, etc. For more information, visit https://cloud.google.com/resource-manager/docs/creating-managing-labels or https://cloud.google.com/run/docs/configuring/labels. Cloud Run API v2 does not support labels with `run.googleapis.com`, `cloud.googleapis.com`, `serving.knative.dev`, or `autoscaling.knative.dev` namespaces, and they will be rejected. All system labels in v1 now have a corresponding field in v2 Job.
  final Map<String, String>? labels,

  /// Email address of the last authenticated modifier.
  final String? lastModifier,

  /// Name of the last created execution.
  final GoogleCloudRunV2ExecutionReferenceResponse? latestCreatedExecution,

  /// The launch stage as defined by [Google Cloud Platform Launch Stages](https://cloud.google.com/terms/launch-stages). Cloud Run supports `ALPHA`, `BETA`, and `GA`. If no value is specified, GA is assumed. Set the launch stage to a preview stage on input to allow use of preview features in that stage. On read (or output), describes whether the resource uses preview features. For example, if ALPHA is provided as input, but only BETA and GA-level features are used, this field will be BETA on output.
  final String? launchStage,

  /// The fully qualified name of this Job. Format: projects/{project}/locations/{location}/jobs/{job}
  final String? name,

  /// The generation of this Job. See comments in `reconciling` for additional information on reconciliation process in Cloud Run.
  final String? observedGeneration,

  /// Returns true if the Job is currently being acted upon by the system to bring it into the desired state. When a new Job is created, or an existing one is updated, Cloud Run will asynchronously perform all necessary steps to bring the Job to the desired state. This process is called reconciliation. While reconciliation is in process, `observed_generation` and `latest_succeeded_execution`, will have transient values that might mismatch the intended state: Once reconciliation is over (and this field is false), there are two possible outcomes: reconciliation succeeded and the state matches the Job, or there was an error, and reconciliation failed. This state can be found in `terminal_condition.state`. If reconciliation succeeded, the following fields will match: `observed_generation` and `generation`, `latest_succeeded_execution` and `latest_created_execution`. If reconciliation failed, `observed_generation` and `latest_succeeded_execution` will have the state of the last succeeded execution or empty for newly created Job. Additional information on the failure can be found in `terminal_condition` and `conditions`.
  final bool? reconciling,

  /// Reserved for future use.
  final bool? satisfiesPzs,

  /// The template used to create executions for this Job.
  final GoogleCloudRunV2ExecutionTemplateResponse? template,

  /// The Condition of this Job, containing its readiness status, and detailed error information in case it did not reach the desired state.
  final GoogleCloudRunV2ConditionResponse? terminalCondition,

  /// Server assigned unique identifier for the Execution. The value is a UUID4 string and guaranteed to remain unchanged until the resource is deleted.
  final String? uid,

  /// The last-modified time.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'binaryAuthorization': ?binaryAuthorization?.toMap(),
      'client': ?client,
      'clientVersion': ?clientVersion,
      'conditions': ?switch (conditions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudRunV2ConditionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createTime': ?createTime,
      'creator': ?creator,
      'deleteTime': ?deleteTime,
      'etag': ?etag,
      'executionCount': ?executionCount,
      'expireTime': ?expireTime,
      'generation': ?generation,
      'labels': ?labels,
      'lastModifier': ?lastModifier,
      'latestCreatedExecution': ?latestCreatedExecution?.toMap(),
      'launchStage': ?launchStage,
      'name': ?name,
      'observedGeneration': ?observedGeneration,
      'reconciling': ?reconciling,
      'satisfiesPzs': ?satisfiesPzs,
      'template': ?template?.toMap(),
      'terminalCondition': ?terminalCondition?.toMap(),
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptional(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      binaryAuthorization: pulumi.decodeNullableObject(
        map['binaryAuthorization'],
        GoogleCloudRunV2BinaryAuthorizationResponse.fromMap,
      ),
      client: pulumi.decodeOptional(map['client'], pulumi.decodeString),
      clientVersion: pulumi.decodeOptional(
        map['clientVersion'],
        pulumi.decodeString,
      ),
      conditions: pulumi.decodeOptional(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRunV2ConditionResponse.fromMap,
        ),
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      creator: pulumi.decodeOptional(map['creator'], pulumi.decodeString),
      deleteTime: pulumi.decodeOptional(map['deleteTime'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      executionCount: pulumi.decodeOptional(
        map['executionCount'],
        pulumi.decodeInt,
      ),
      expireTime: pulumi.decodeOptional(map['expireTime'], pulumi.decodeString),
      generation: pulumi.decodeOptional(map['generation'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastModifier: pulumi.decodeOptional(
        map['lastModifier'],
        pulumi.decodeString,
      ),
      latestCreatedExecution: pulumi.decodeNullableObject(
        map['latestCreatedExecution'],
        GoogleCloudRunV2ExecutionReferenceResponse.fromMap,
      ),
      launchStage: pulumi.decodeOptional(
        map['launchStage'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      observedGeneration: pulumi.decodeOptional(
        map['observedGeneration'],
        pulumi.decodeString,
      ),
      reconciling: pulumi.decodeOptional(map['reconciling'], pulumi.decodeBool),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      template: pulumi.decodeNullableObject(
        map['template'],
        GoogleCloudRunV2ExecutionTemplateResponse.fromMap,
      ),
      terminalCondition: pulumi.decodeNullableObject(
        map['terminalCondition'],
        GoogleCloudRunV2ConditionResponse.fromMap,
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
