// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_rag_corpus_corpus_status.dart';
import 'ai_rag_corpus_encryption_spec.dart';
import 'ai_rag_corpus_vector_db_config.dart';
import 'ai_rag_corpus_vertex_ai_search_config.dart';

/// Input properties used for looking up and filtering AiRagCorpus resources.
class const AiRagCorpusState({
  /// Output only. RagCorpus state.
  /// Structure is documented below.
  final pulumi.Input<List<AiRagCorpusCorpusStatus>?>? corpusStatuses,

  /// Output only. Timestamp when this RagCorpus was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Optional. The description of the RagCorpus.
  final pulumi.Input<String?>? description,

  /// Required. The display name of the RagCorpus. The name can be up to 128
  /// characters long and can consist of any UTF-8 characters.
  final pulumi.Input<String?>? displayName,

  /// Optional. Immutable. The CMEK key name used to encrypt at-rest data
  /// related to this corpus. Only applicable to RagManagedDb option for Vector
  /// DB. This field can only be set at corpus creation time, and cannot be
  /// updated or deleted.
  /// Structure is documented below.
  final pulumi.Input<AiRagCorpusEncryptionSpec?>? encryptionSpec,

  /// The generated name of the RagCorpus, in the format
  /// projects/{project}/locations/{location}/ragCorpora/{rag_corpus}.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The region of the RagCorpus. eg europe-west4
  final pulumi.Input<String?>? region,

  /// Output only. Timestamp when this RagCorpus was last updated.
  final pulumi.Input<String?>? updateTime,

  /// Optional. Immutable. The config for the RAG-managed Vector DB.
  /// Structure is documented below.
  final pulumi.Input<AiRagCorpusVectorDbConfig?>? vectorDbConfig,

  /// Optional. Immutable. The config for the Vertex AI Search.
  /// Structure is documented below.
  final pulumi.Input<AiRagCorpusVertexAiSearchConfig?>? vertexAiSearchConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'corpusStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiRagCorpusCorpusStatus>,
            List<Map<String, dynamic>>
          >(
            corpusStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  AiRagCorpusCorpusStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'displayName': ?displayName,
      'encryptionSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagCorpusEncryptionSpec,
            Map<String, dynamic>
          >(encryptionSpec, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'region': ?region,
      'updateTime': ?updateTime,
      'vectorDbConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagCorpusVectorDbConfig,
            Map<String, dynamic>
          >(vectorDbConfig, (value) => value.toMap()),
      'vertexAiSearchConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiRagCorpusVertexAiSearchConfig,
            Map<String, dynamic>
          >(vertexAiSearchConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      corpusStatuses: pulumi.decodeOptionalInput(
        map['corpusStatuses'],
        (value) =>
            pulumi.decodeObjectList(value, AiRagCorpusCorpusStatus.fromMap),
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
      encryptionSpec: pulumi.decodeOptionalObjectInput(
        map['encryptionSpec'],
        AiRagCorpusEncryptionSpec.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      vectorDbConfig: pulumi.decodeOptionalObjectInput(
        map['vectorDbConfig'],
        AiRagCorpusVectorDbConfig.fromMap,
      ),
      vertexAiSearchConfig: pulumi.decodeOptionalObjectInput(
        map['vertexAiSearchConfig'],
        AiRagCorpusVertexAiSearchConfig.fromMap,
      ),
    );
  }
}
