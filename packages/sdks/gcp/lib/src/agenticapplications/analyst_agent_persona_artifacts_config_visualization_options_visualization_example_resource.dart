// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyst_agent_persona_artifacts_config_visualization_options_visualization_example_resource_bigquery_resource.dart';
import 'analyst_agent_persona_artifacts_config_visualization_options_visualization_example_resource_f1_resource.dart';
import 'analyst_agent_persona_artifacts_config_visualization_options_visualization_example_resource_google_cloud_storage_resource.dart';
import 'analyst_agent_persona_artifacts_config_visualization_options_visualization_example_resource_google_drive_resource.dart';
import 'analyst_agent_persona_artifacts_config_visualization_options_visualization_example_resource_raw_file_resource.dart';

class const AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResource({
  /// Represents a BigQuery resource.
  /// Structure is documented below.
  final pulumi.Input<
    AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceBigqueryResource?
  >?
  bigqueryResource,

  /// A user-friendly name for this resource. This can be shown to the user
  /// and used by the model.
  final pulumi.Input<String?>? displayLabel,

  /// - Represents an F1 resource.
  /// Structure is documented below.
  final pulumi.Input<
    AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceF1Resource?
  >?
  f1Resource,

  /// Represents a Google Cloud Storage resource.
  /// Structure is documented below.
  final pulumi.Input<
    AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceGoogleCloudStorageResource?
  >?
  googleCloudStorageResource,

  /// Represents a Google Drive resource.
  /// Structure is documented below.
  final pulumi.Input<
    AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceGoogleDriveResource?
  >?
  googleDriveResource,

  /// A description of the resource. The model may use this, it will not be
  /// shown to users.
  final pulumi.Input<String?>? modelDescription,

  /// Represents a raw file resource.
  /// Structure is documented below.
  final pulumi.Input<
    AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceRawFileResource?
  >?
  rawFileResource,

  /// If true, use RAG to retrieve relevant information from the resources.
  /// Must only be set for file-based resources.
  final pulumi.Input<bool?>? useRag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryResource':
          ?pulumi.Input.mapOptionalInputValue<
            AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceBigqueryResource,
            Map<String, dynamic>
          >(bigqueryResource, (value) => value.toMap()),
      'displayLabel': ?displayLabel,
      'f1Resource':
          ?pulumi.Input.mapOptionalInputValue<
            AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceF1Resource,
            Map<String, dynamic>
          >(f1Resource, (value) => value.toMap()),
      'googleCloudStorageResource':
          ?pulumi.Input.mapOptionalInputValue<
            AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceGoogleCloudStorageResource,
            Map<String, dynamic>
          >(googleCloudStorageResource, (value) => value.toMap()),
      'googleDriveResource':
          ?pulumi.Input.mapOptionalInputValue<
            AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceGoogleDriveResource,
            Map<String, dynamic>
          >(googleDriveResource, (value) => value.toMap()),
      'modelDescription': ?modelDescription,
      'rawFileResource':
          ?pulumi.Input.mapOptionalInputValue<
            AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceRawFileResource,
            Map<String, dynamic>
          >(rawFileResource, (value) => value.toMap()),
      'useRag': ?useRag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryResource: pulumi.decodeOptionalObjectInput(
        map['bigqueryResource'],
        AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceBigqueryResource
            .fromMap,
      ),
      displayLabel: pulumi.decodeOptionalInput(
        map['displayLabel'],
        pulumi.decodeString,
      ),
      f1Resource: pulumi.decodeOptionalObjectInput(
        map['f1Resource'],
        AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceF1Resource
            .fromMap,
      ),
      googleCloudStorageResource: pulumi.decodeOptionalObjectInput(
        map['googleCloudStorageResource'],
        AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceGoogleCloudStorageResource
            .fromMap,
      ),
      googleDriveResource: pulumi.decodeOptionalObjectInput(
        map['googleDriveResource'],
        AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceGoogleDriveResource
            .fromMap,
      ),
      modelDescription: pulumi.decodeOptionalInput(
        map['modelDescription'],
        pulumi.decodeString,
      ),
      rawFileResource: pulumi.decodeOptionalObjectInput(
        map['rawFileResource'],
        AnalystAgentPersonaArtifactsConfigVisualizationOptionsVisualizationExampleResourceRawFileResource
            .fromMap,
      ),
      useRag: pulumi.decodeOptionalInput(map['useRag'], pulumi.decodeBool),
    );
  }
}
