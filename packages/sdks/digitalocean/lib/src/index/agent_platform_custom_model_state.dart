// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_platform_custom_model_active_deployment.dart';
import 'agent_platform_custom_model_source_ref.dart';

/// Input properties used for looking up and filtering AgentPlatformCustomModel resources.
class const AgentPlatformCustomModelState({
  /// Whether the caller accepts the model provider's terms and conditions. Write-only.
  final pulumi.Input<bool?>? acceptTermsAndConditions,

  /// Active dedicated inference deployments referencing this custom model.
  final pulumi.Input<List<AgentPlatformCustomModelActiveDeployment>?>?
  activeDeployments,

  /// Model architecture as reported by the importer.
  final pulumi.Input<String?>? architecture,

  /// Maximum context length supported by the model.
  final pulumi.Input<int?>? contextLength,

  /// Estimated monthly cost of running the custom model.
  final pulumi.Input<int?>? costEstimatePerMonth,

  /// Timestamp when the custom model was created.
  final pulumi.Input<String?>? createdAt,

  /// Description of the custom model.
  final pulumi.Input<String?>? description,

  /// Error message if the custom model import failed.
  final pulumi.Input<String?>? errorMessage,

  /// Number of files that make up the imported model.
  final pulumi.Input<int?>? fileCount,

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
  final pulumi.Input<AgentPlatformCustomModelSourceRef?>? sourceRef,

  /// Source of the model to import. One of SOURCE_TYPE_HUGGINGFACE, SOURCE_TYPE_SPACES_BUCKET, SOURCE_TYPE_SDK_UPLOAD, SOURCE_TYPE_FINE_TUNING.
  final pulumi.Input<String?>? sourceType,

  /// Current status of the custom model.
  final pulumi.Input<String?>? status,

  /// Region where the custom model artifacts are stored.
  final pulumi.Input<String?>? storageRegion,

  /// User-defined tags associated with the custom model.
  final pulumi.Input<List<String>?>? tags,

  /// ID of the team that owns the custom model.
  final pulumi.Input<String?>? teamId,

  /// Total size of the imported model artifacts in bytes.
  final pulumi.Input<String?>? totalSizeBytes,

  /// Timestamp when the custom model was last updated.
  final pulumi.Input<String?>? updatedAt,

  /// UUID of the custom model.
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceptTermsAndConditions': ?acceptTermsAndConditions,
      'activeDeployments':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPlatformCustomModelActiveDeployment>,
            List<Map<String, dynamic>>
          >(
            activeDeployments,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPlatformCustomModelActiveDeployment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'architecture': ?architecture,
      'contextLength': ?contextLength,
      'costEstimatePerMonth': ?costEstimatePerMonth,
      'createdAt': ?createdAt,
      'description': ?description,
      'errorMessage': ?errorMessage,
      'fileCount': ?fileCount,
      'inputModalities': ?inputModalities,
      'license': ?license,
      'name': ?name,
      'outputModalities': ?outputModalities,
      'parameters': ?parameters,
      'preferredGpuRegion': ?preferredGpuRegion,
      'sourceRef':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPlatformCustomModelSourceRef,
            Map<String, dynamic>
          >(sourceRef, (value) => value.toMap()),
      'sourceType': ?sourceType,
      'status': ?status,
      'storageRegion': ?storageRegion,
      'tags': ?tags,
      'teamId': ?teamId,
      'totalSizeBytes': ?totalSizeBytes,
      'updatedAt': ?updatedAt,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptTermsAndConditions: pulumi.decodeOptionalInput(
        map['acceptTermsAndConditions'],
        pulumi.decodeBool,
      ),
      activeDeployments: pulumi.decodeOptionalInput(
        map['activeDeployments'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPlatformCustomModelActiveDeployment.fromMap,
        ),
      ),
      architecture: pulumi.decodeOptionalInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      contextLength: pulumi.decodeOptionalInput(
        map['contextLength'],
        pulumi.decodeInt,
      ),
      costEstimatePerMonth: pulumi.decodeOptionalInput(
        map['costEstimatePerMonth'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      errorMessage: pulumi.decodeOptionalInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      fileCount: pulumi.decodeOptionalInput(map['fileCount'], pulumi.decodeInt),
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
      sourceRef: pulumi.decodeOptionalObjectInput(
        map['sourceRef'],
        AgentPlatformCustomModelSourceRef.fromMap,
      ),
      sourceType: pulumi.decodeOptionalInput(
        map['sourceType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      storageRegion: pulumi.decodeOptionalInput(
        map['storageRegion'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      teamId: pulumi.decodeOptionalInput(map['teamId'], pulumi.decodeString),
      totalSizeBytes: pulumi.decodeOptionalInput(
        map['totalSizeBytes'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
