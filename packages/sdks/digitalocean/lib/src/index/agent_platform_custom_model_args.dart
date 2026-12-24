// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_platform_custom_model_source_ref.dart';

/// {@template pulumi_index_agent_platform_custom_model_agent_platform_custom_model_args_doc}
/// The set of arguments for AgentPlatformCustomModel.
/// {@endtemplate}
/// {@macro pulumi_index_agent_platform_custom_model_agent_platform_custom_model_args_doc}
class const AgentPlatformCustomModelArgs({
  /// Whether the caller accepts the model provider's terms and conditions. Write-only.
  final pulumi.Input<bool?>? acceptTermsAndConditions,

  /// Description of the custom model.
  final pulumi.Input<String?>? description,

  /// Input modalities supported by the model. Defaults to the values reported by the importer. Caller-supplied overrides are honored only for SOURCE_TYPE_SPACES_BUCKET imports.
  final pulumi.Input<List<String>?>? inputModalities,

  /// License of the model. Defaults to the value reported by the importer. Caller-supplied overrides are honored only for SOURCE_TYPE_SPACES_BUCKET imports.
  final pulumi.Input<String?>? license,

  /// A human-readable name for the custom model.
  final pulumi.Input<String?>? name,

  /// Output modalities produced by the model. Defaults to the values reported by the importer. Caller-supplied overrides are honored only for SOURCE_TYPE_SPACES_BUCKET imports.
  final pulumi.Input<List<String>?>? outputModalities,

  /// Parameter-count summary for the model. Defaults to the value reported by the importer. Caller-supplied overrides are honored only for SOURCE_TYPE_SPACES_BUCKET imports.
  final pulumi.Input<String?>? parameters,

  /// Preferred GPU region where the model artifacts should be staged.
  final pulumi.Input<String?>? preferredGpuRegion,

  /// Reference to the source from which to import the custom model.
  required final pulumi.Input<AgentPlatformCustomModelSourceRef> sourceRef,

  /// Source of the model to import. One of SOURCE_TYPE_HUGGINGFACE, SOURCE_TYPE_SPACES_BUCKET, SOURCE_TYPE_SDK_UPLOAD, SOURCE_TYPE_FINE_TUNING.
  required final pulumi.Input<String> sourceType,

  /// User-defined tags associated with the custom model.
  final pulumi.Input<List<String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptTermsAndConditions': ?acceptTermsAndConditions,
      'description': ?description,
      'inputModalities': ?inputModalities,
      'license': ?license,
      'name': ?name,
      'outputModalities': ?outputModalities,
      'parameters': ?parameters,
      'preferredGpuRegion': ?preferredGpuRegion,
      'sourceRef':
          pulumi.Input.mapInputValue<
            AgentPlatformCustomModelSourceRef,
            Map<String, dynamic>
          >(sourceRef, (value) => value.toMap()),
      'sourceType': sourceType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptTermsAndConditions: pulumi.decodeOptionalInput(
        map['acceptTermsAndConditions'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      inputModalities: pulumi.decodeOptionalInput(
        map['inputModalities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      license: pulumi.decodeOptionalInput(map['license'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputModalities: pulumi.decodeOptionalInput(
        map['outputModalities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        pulumi.decodeString,
      ),
      preferredGpuRegion: pulumi.decodeOptionalInput(
        map['preferredGpuRegion'],
        pulumi.decodeString,
      ),
      sourceRef: pulumi.decodeObjectInput(
        map['sourceRef'],
        AgentPlatformCustomModelSourceRef.fromMap,
      ),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
