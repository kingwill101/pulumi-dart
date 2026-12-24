// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_agent_platform_custom_models_custom_model_active_deployment.dart';
import 'get_agent_platform_custom_models_custom_model_source_ref.dart';

class const GetAgentPlatformCustomModelsCustomModel({
  /// Active dedicated inference deployments referencing this custom model.
  required final pulumi.Input<
    List<GetAgentPlatformCustomModelsCustomModelActiveDeployment>
  >
  activeDeployments,

  /// Model architecture as reported by the importer.
  required final pulumi.Input<String> architecture,

  /// Maximum context length supported by the model.
  required final pulumi.Input<int> contextLength,

  /// Estimated monthly cost of running the custom model.
  required final pulumi.Input<int> costEstimatePerMonth,

  /// Timestamp when the custom model was created.
  required final pulumi.Input<String> createdAt,

  /// Description of the custom model.
  required final pulumi.Input<String> description,

  /// Error message if the custom model import failed.
  required final pulumi.Input<String> errorMessage,

  /// Number of files that make up the imported model.
  required final pulumi.Input<int> fileCount,

  /// Input modalities supported by the model (e.g. text, image).
  required final pulumi.Input<List<String>> inputModalities,

  /// License of the custom model, as reported by the source.
  required final pulumi.Input<String> license,

  /// Human-readable name of the custom model.
  required final pulumi.Input<String> name,

  /// Output modalities produced by the model.
  required final pulumi.Input<List<String>> outputModalities,

  /// Parameter-count summary reported by the importer.
  required final pulumi.Input<String> parameters,

  /// Reference to the source from which the custom model was imported.
  required final pulumi.Input<
    List<GetAgentPlatformCustomModelsCustomModelSourceRef>
  >
  sourceReves,

  /// Source type of the custom model (e.g. SOURCE_TYPE_HUGGINGFACE, SOURCE_TYPE_SPACES_BUCKET).
  required final pulumi.Input<String> sourceType,

  /// Current status of the custom model (e.g. STATUS_IMPORTING, STATUS_READY, STATUS_FAILED).
  required final pulumi.Input<String> status,

  /// Region where the custom model artifacts are stored.
  required final pulumi.Input<String> storageRegion,

  /// User-defined tags associated with the custom model.
  required final pulumi.Input<List<String>> tags,

  /// ID of the team that owns the custom model.
  required final pulumi.Input<String> teamId,

  /// Total size of the imported model artifacts in bytes (string-encoded int64).
  required final pulumi.Input<String> totalSizeBytes,

  /// Timestamp when the custom model was last updated.
  required final pulumi.Input<String> updatedAt,

  /// UUID of the custom model.
  required final pulumi.Input<String> uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeDeployments':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformCustomModelsCustomModelActiveDeployment>,
            List<Map<String, dynamic>>
          >(
            activeDeployments,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformCustomModelsCustomModelActiveDeployment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'architecture': architecture,
      'contextLength': contextLength,
      'costEstimatePerMonth': costEstimatePerMonth,
      'createdAt': createdAt,
      'description': description,
      'errorMessage': errorMessage,
      'fileCount': fileCount,
      'inputModalities': inputModalities,
      'license': license,
      'name': name,
      'outputModalities': outputModalities,
      'parameters': parameters,
      'sourceReves':
          pulumi.Input.mapInputValue<
            List<GetAgentPlatformCustomModelsCustomModelSourceRef>,
            List<Map<String, dynamic>>
          >(
            sourceReves,
            (value) =>
                pulumi.Input.encodeList<
                  GetAgentPlatformCustomModelsCustomModelSourceRef,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceType': sourceType,
      'status': status,
      'storageRegion': storageRegion,
      'tags': tags,
      'teamId': teamId,
      'totalSizeBytes': totalSizeBytes,
      'updatedAt': updatedAt,
      'uuid': uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeDeployments: pulumi.decodeInput(
        map['activeDeployments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformCustomModelsCustomModelActiveDeployment.fromMap,
        ),
      ),
      architecture: pulumi.decodeInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      contextLength: pulumi.decodeInput(map['contextLength'], pulumi.decodeInt),
      costEstimatePerMonth: pulumi.decodeInput(
        map['costEstimatePerMonth'],
        pulumi.decodeInt,
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      errorMessage: pulumi.decodeInput(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      fileCount: pulumi.decodeInput(map['fileCount'], pulumi.decodeInt),
      inputModalities: pulumi.decodeInput(
        map['inputModalities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      license: pulumi.decodeInput(map['license'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      outputModalities: pulumi.decodeInput(
        map['outputModalities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      parameters: pulumi.decodeInput(map['parameters'], pulumi.decodeString),
      sourceReves: pulumi.decodeInput(
        map['sourceReves'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAgentPlatformCustomModelsCustomModelSourceRef.fromMap,
        ),
      ),
      sourceType: pulumi.decodeInput(map['sourceType'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      storageRegion: pulumi.decodeInput(
        map['storageRegion'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      teamId: pulumi.decodeInput(map['teamId'], pulumi.decodeString),
      totalSizeBytes: pulumi.decodeInput(
        map['totalSizeBytes'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      uuid: pulumi.decodeInput(map['uuid'], pulumi.decodeString),
    );
  }
}
