// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_rag_file_gcs_source.dart';
import 'ai_rag_file_google_drive_source.dart';
import 'ai_rag_file_rag_file_parsing_config.dart';
import 'ai_rag_file_rag_file_transformation_config.dart';

/// {@template pulumi_vertex_ai_rag_file_ai_rag_file_args_doc}
/// The set of arguments for AiRagFile.
/// {@endtemplate}
/// {@macro pulumi_vertex_ai_rag_file_ai_rag_file_args_doc}
class const AiRagFileArgs({
  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The Cloud Storage location of the file to import.
  /// Structure is documented below.
  final pulumi.Input<AiRagFileGcsSource?>? gcsSource,

  /// The Google Drive location of the file to import.
  /// Structure is documented below.
  final pulumi.Input<AiRagFileGoogleDriveSource?>? googleDriveSource,

  /// The maximum number of queries per minute that the import is allowed to make
  /// to the embedding model specified on the RagCorpus.
  final pulumi.Input<int?>? maxEmbeddingRequestsPerMin,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The ID of the RagCorpus to import the file into, for example the `name`
  /// attribute of a `gcp.vertex.AiRagCorpus` resource.
  required final pulumi.Input<String> ragCorpus,

  /// The parsing config used when importing the file. The default parser is used
  /// if this field is not set.
  /// Structure is documented below.
  final pulumi.Input<AiRagFileRagFileParsingConfig?>? ragFileParsingConfig,

  /// The transformation config used when importing the file.
  /// Structure is documented below.
  final pulumi.Input<AiRagFileRagFileTransformationConfig?>?
  ragFileTransformationConfig,

  /// The region of the RagCorpus. eg europe-west4
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'gcsSource':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagFileGcsSource,
            Map<String, dynamic>
          >(gcsSource, (value) => value.toMap()),
      'googleDriveSource':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagFileGoogleDriveSource,
            Map<String, dynamic>
          >(googleDriveSource, (value) => value.toMap()),
      'maxEmbeddingRequestsPerMin': ?maxEmbeddingRequestsPerMin,
      'project': ?project,
      'ragCorpus': ragCorpus,
      'ragFileParsingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagFileRagFileParsingConfig,
            Map<String, dynamic>
          >(ragFileParsingConfig, (value) => value.toMap()),
      'ragFileTransformationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagFileRagFileTransformationConfig,
            Map<String, dynamic>
          >(ragFileTransformationConfig, (value) => value.toMap()),
      'region': region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      gcsSource: pulumi.decodeOptionalObjectInput(
        map['gcsSource'],
        AiRagFileGcsSource.fromMap,
      ),
      googleDriveSource: pulumi.decodeOptionalObjectInput(
        map['googleDriveSource'],
        AiRagFileGoogleDriveSource.fromMap,
      ),
      maxEmbeddingRequestsPerMin: pulumi.decodeOptionalInput(
        map['maxEmbeddingRequestsPerMin'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      ragCorpus: pulumi.decodeInput(map['ragCorpus'], pulumi.decodeString),
      ragFileParsingConfig: pulumi.decodeOptionalObjectInput(
        map['ragFileParsingConfig'],
        AiRagFileRagFileParsingConfig.fromMap,
      ),
      ragFileTransformationConfig: pulumi.decodeOptionalObjectInput(
        map['ragFileTransformationConfig'],
        AiRagFileRagFileTransformationConfig.fromMap,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
    );
  }
}
