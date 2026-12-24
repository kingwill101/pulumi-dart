// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_reasoning_engine_context_spec.dart';
import 'ai_reasoning_engine_encryption_spec.dart';
import 'ai_reasoning_engine_spec.dart';
import 'ai_reasoning_engine_traffic_config.dart';

/// Input properties used for looking up and filtering AiReasoningEngine resources.
class const AiReasoningEngineState({
  /// Optional. Configuration for how Agent Engine sub-resources should manage context.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineContextSpec?>? contextSpec,

  /// The timestamp of when the Index was created in RFC3339 UTC "Zulu" format,
  /// with nanosecond resolution and up to nine fractional digits.
  final pulumi.Input<String?>? createTime,

  /// Optional. The deletion policy for the reasoning engine.
  /// Setting this to FORCE allows the reasoning engine to be deleted regardless of child undeleted resources.
  ///
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is permitted.
  final pulumi.Input<String?>? deletionPolicy,

  /// The description of the ReasoningEngine.
  final pulumi.Input<String?>? description,

  /// The display name of the ReasoningEngine.
  final pulumi.Input<String?>? displayName,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Optional. Customer-managed encryption key spec for a ReasoningEngine.
  /// If set, this ReasoningEngine and all sub-resources of this ReasoningEngine
  /// will be secured by this key.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineEncryptionSpec?>? encryptionSpec,

  /// The labels associated with this ReasoningEngine. You can use these to
  /// organize and group your ReasoningEngines.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The generated name of the ReasoningEngine, in the format
  /// projects/{project}/locations/{location}/reasoningEngines/{reasoningEngine}
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The region of the reasoning engine. eg us-central1
  final pulumi.Input<String?>? region,

  /// Optional. Configurations of the ReasoningEngine.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineSpec?>? spec,

  /// (Optional, Beta)
  /// Optional. Traffic distribution configuration for the Reasoning Engine.
  /// &gt; **Note:** Because revision IDs do not exist before the resource is created, the best practice for initial deployment is to set `trafficSplitAlwaysLatest {}`. Once the resource is created, you can update the configuration to a manual split using newly generated revision IDs, short names (e.g. `rev-1`), or keywords such as `LATEST` and `PREVIOUS`.
  /// Structure is documented below.
  final pulumi.Input<AiReasoningEngineTrafficConfig?>? trafficConfig,

  /// The timestamp of when the Index was last updated in RFC3339 UTC "Zulu"
  /// format, with nanosecond resolution and up to nine fractional digits.
  final pulumi.Input<String?>? updateTime,

  /// (Beta)
  /// Output only. The URL of the reasoning engine.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contextSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineContextSpec,
            Map<String, dynamic>
          >(contextSpec, (value) => value.toMap()),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'effectiveLabels': ?effectiveLabels,
      'encryptionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineEncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'labels': ?labels,
      'name': ?name,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'region': ?region,
      'spec':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineSpec,
            Map<String, dynamic>
          >(spec, (value) => value.toMap()),
      'trafficConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiReasoningEngineTrafficConfig,
            Map<String, dynamic>
          >(trafficConfig, (value) => value.toMap()),
      'updateTime': ?updateTime,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contextSpec: pulumi.decodeOptionalObjectInput(
        map['contextSpec'],
        AiReasoningEngineContextSpec.fromMap,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      encryptionSpec: pulumi.decodeOptionalObjectInput(
        map['encryptionSpec'],
        AiReasoningEngineEncryptionSpec.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      spec: pulumi.decodeOptionalObjectInput(
        map['spec'],
        AiReasoningEngineSpec.fromMap,
      ),
      trafficConfig: pulumi.decodeOptionalObjectInput(
        map['trafficConfig'],
        AiReasoningEngineTrafficConfig.fromMap,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
