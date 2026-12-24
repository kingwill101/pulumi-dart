// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_agent_anomaly_detection_scope_encryption_spec.dart';

/// Input properties used for looking up and filtering AiAgentAnomalyDetectionScope resources.
class const AiAgentAnomalyDetectionScopeState({
  /// The ID to use for the AgentAnomalyDetectionScope, which will become the
  /// final component of the scope's resource name. This value should be 1-63
  /// characters and valid characters are /[a-z][0-9]-/.
  final pulumi.Input<String?>? agentAnomalyDetectionScopeId,

  /// When true, newly discovered agents that share log and observability
  /// buckets with this scope are automatically enrolled as ACTIVE monitored
  /// agents, up to the project's monitored agent quota. When false, newly
  /// discovered agents are added as DISABLED monitored agents and must be
  /// enabled explicitly.
  final pulumi.Input<bool?>? autoEnroll,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User provided display name of the AgentAnomalyDetectionScope.
  final pulumi.Input<String?>? displayName,

  /// Customer-managed encryption key spec for the scope. If set, this scope
  /// and all sub-resources are secured by this key. The key must be a Cloud
  /// KMS key co-located with the scope location (for example, `us` for a `us`
  /// scope, `europe` for an `eu` scope, or matching single region).
  /// Structure is documented below.
  final pulumi.Input<AiAgentAnomalyDetectionScopeEncryptionSpec?>?
  encryptionSpec,

  /// Customer owned Cloud Logging bucket resource names attached to this scope.
  /// Format: projects/{{project}}/locations/{{location}}/buckets/{{bucket}}.
  final pulumi.Input<List<String>?>? logBuckets,

  /// The resource name of the AgentAnomalyDetectionScope, in the format
  /// projects/{{project}}/locations/{{location}}/agentAnomalyDetectionScopes/{{agent_anomaly_detection_scope}}
  final pulumi.Input<String?>? name,

  /// Customer owned Cloud Observability bucket resource names attached to this
  /// scope.
  /// Format: projects/{{project}}/locations/{{location}}/buckets/{{bucket}}/datasets/{{dataset}}.
  final pulumi.Input<List<String>?>? observabilityBuckets,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The region of the AgentAnomalyDetectionScope, e.g. us-central1.
  final pulumi.Input<String?>? region,

  /// The lifecycle state of the scope.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentAnomalyDetectionScopeId': ?agentAnomalyDetectionScopeId,
      'autoEnroll': ?autoEnroll,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'encryptionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiAgentAnomalyDetectionScopeEncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'logBuckets': ?logBuckets,
      'name': ?name,
      'observabilityBuckets': ?observabilityBuckets,
      'project': ?project,
      'region': ?region,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentAnomalyDetectionScopeId: pulumi.decodeOptionalInput(
        map['agentAnomalyDetectionScopeId'],
        pulumi.decodeString,
      ),
      autoEnroll: pulumi.decodeOptionalInput(
        map['autoEnroll'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      encryptionSpec: pulumi.decodeOptionalObjectInput(
        map['encryptionSpec'],
        AiAgentAnomalyDetectionScopeEncryptionSpec.fromMap,
      ),
      logBuckets: pulumi.decodeOptionalInput(
        map['logBuckets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      observabilityBuckets: pulumi.decodeOptionalInput(
        map['observabilityBuckets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
