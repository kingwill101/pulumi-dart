// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'analyst_agent_persona_resource_bigquery_resource.dart';
import 'analyst_agent_persona_resource_f1_resource.dart';
import 'analyst_agent_persona_resource_google_cloud_storage_resource.dart';
import 'analyst_agent_persona_resource_google_drive_resource.dart';
import 'analyst_agent_persona_resource_raw_file_resource.dart';

class const AnalystAgentPersonaResource({
  /// Represents a BigQuery resource.
  final pulumi.Input<AnalystAgentPersonaResourceBigqueryResource?>?
  bigqueryResource,

  /// A user-friendly name for this resource. This can be shown to the user
  /// and used by the model.
  final pulumi.Input<String?>? displayLabel,

  /// - Represents an F1 resource.
  final pulumi.Input<AnalystAgentPersonaResourceF1Resource?>? f1Resource,

  /// Represents a Google Cloud Storage resource.
  final pulumi.Input<AnalystAgentPersonaResourceGoogleCloudStorageResource?>?
  googleCloudStorageResource,

  /// Represents a Google Drive resource.
  final pulumi.Input<AnalystAgentPersonaResourceGoogleDriveResource?>?
  googleDriveResource,

  /// The description of the persona review, used by the model.
  final pulumi.Input<String?>? modelDescription,

  /// Represents a raw file resource.
  final pulumi.Input<AnalystAgentPersonaResourceRawFileResource?>?
  rawFileResource,

  /// If true, use RAG to retrieve relevant information from the resources.
  ///
  /// Must only be set for file-based resources.
  final pulumi.Input<bool?>? useRag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bigqueryResource':
          ?pulumi.Input.mapOptionalInputValue<
            AnalystAgentPersonaResourceBigqueryResource,
            Map<String, dynamic>
          >(bigqueryResource, (value) => value.toMap()),
      'displayLabel': ?displayLabel,
      'f1Resource':
          ?pulumi.Input.mapOptionalInputValue<
            AnalystAgentPersonaResourceF1Resource,
            Map<String, dynamic>
          >(f1Resource, (value) => value.toMap()),
      'googleCloudStorageResource':
          ?pulumi.Input.mapOptionalInputValue<
            AnalystAgentPersonaResourceGoogleCloudStorageResource,
            Map<String, dynamic>
          >(googleCloudStorageResource, (value) => value.toMap()),
      'googleDriveResource':
          ?pulumi.Input.mapOptionalInputValue<
            AnalystAgentPersonaResourceGoogleDriveResource,
            Map<String, dynamic>
          >(googleDriveResource, (value) => value.toMap()),
      'modelDescription': ?modelDescription,
      'rawFileResource':
          ?pulumi.Input.mapOptionalInputValue<
            AnalystAgentPersonaResourceRawFileResource,
            Map<String, dynamic>
          >(rawFileResource, (value) => value.toMap()),
      'useRag': ?useRag,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bigqueryResource: pulumi.decodeOptionalObjectInput(
        map['bigqueryResource'],
        AnalystAgentPersonaResourceBigqueryResource.fromMap,
      ),
      displayLabel: pulumi.decodeOptionalInput(
        map['displayLabel'],
        pulumi.decodeString,
      ),
      f1Resource: pulumi.decodeOptionalObjectInput(
        map['f1Resource'],
        AnalystAgentPersonaResourceF1Resource.fromMap,
      ),
      googleCloudStorageResource: pulumi.decodeOptionalObjectInput(
        map['googleCloudStorageResource'],
        AnalystAgentPersonaResourceGoogleCloudStorageResource.fromMap,
      ),
      googleDriveResource: pulumi.decodeOptionalObjectInput(
        map['googleDriveResource'],
        AnalystAgentPersonaResourceGoogleDriveResource.fromMap,
      ),
      modelDescription: pulumi.decodeOptionalInput(
        map['modelDescription'],
        pulumi.decodeString,
      ),
      rawFileResource: pulumi.decodeOptionalObjectInput(
        map['rawFileResource'],
        AnalystAgentPersonaResourceRawFileResource.fromMap,
      ),
      useRag: pulumi.decodeOptionalInput(map['useRag'], pulumi.decodeBool),
    );
  }
}
