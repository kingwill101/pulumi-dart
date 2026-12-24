// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_search_instance_custom_metadata.dart';
import 'ai_search_instance_index_method.dart';
import 'ai_search_instance_indexing_options.dart';
import 'ai_search_instance_metadata.dart';
import 'ai_search_instance_public_endpoint_params.dart';
import 'ai_search_instance_retrieval_options.dart';
import 'ai_search_instance_source_params.dart';

/// Input properties used for looking up and filtering AiSearchInstance resources.
class const AiSearchInstanceState({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? aiGatewayId,

  /// AI Search instance ID. Lowercase alphanumeric, hyphens, and underscores.
  final pulumi.Input<String?>? aiSearchInstanceId,

  /// A Workers AI model ID or an AI Gateway model ID compatible with the OpenAI Chat Completions API. An empty string uses the configured or default model.
  final pulumi.Input<String?>? aisearchModel,
  final pulumi.Input<bool?>? cache,

  /// Available values: "super*strict*match", "close*enough", "flexible*friend", "anythingGoes".
  final pulumi.Input<String?>? cacheThreshold,

  /// Cache entry TTL in seconds. Allowed values: 600 (10min), 1800 (30min), 3600 (1h), 7200 (2h), 21600 (6h), 43200 (12h), 86400 (24h), 172800 (48h), 259200 (72h), 518400 (6d).
  /// Available values: 600, 1800, 3600, 7200, 21600, 43200, 86400, 172800, 259200, 518400.
  final pulumi.Input<double?>? cacheTtl,
  final pulumi.Input<bool?>? chunk,
  final pulumi.Input<int?>? chunkOverlap,
  final pulumi.Input<int?>? chunkSize,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<String?>? createdBy,
  final pulumi.Input<List<AiSearchInstanceCustomMetadata>?>? customMetadatas,
  final pulumi.Input<String?>? embeddingModel,
  final pulumi.Input<bool?>? enable,
  final pulumi.Input<double?>? engineVersion,

  /// Available values: "max", "rrf".
  final pulumi.Input<String?>? fusionMethod,

  /// Deprecated — use indexMethod instead. Defaults to true for new instances; set false to create a vector-only instance.
  final pulumi.Input<bool?>? hybridSearchEnabled,

  /// Controls which storage backends indexing uses. Defaults to vector and keyword indexing for new instances. When set, both vector and keyword are required.
  final pulumi.Input<AiSearchInstanceIndexMethod?>? indexMethod,
  final pulumi.Input<AiSearchInstanceIndexingOptions?>? indexingOptions,
  final pulumi.Input<String?>? lastActivity,
  final pulumi.Input<int?>? maxNumResults,
  final pulumi.Input<AiSearchInstanceMetadata?>? metadata,
  final pulumi.Input<String?>? modifiedAt,
  final pulumi.Input<String?>? modifiedBy,
  final pulumi.Input<String?>? namespace,
  final pulumi.Input<bool?>? paused,
  final pulumi.Input<String?>? publicEndpointId,
  final pulumi.Input<AiSearchInstancePublicEndpointParams?>?
  publicEndpointParams,
  final pulumi.Input<bool?>? reranking,
  final pulumi.Input<String?>? rerankingModel,
  final pulumi.Input<AiSearchInstanceRetrievalOptions?>? retrievalOptions,

  /// A Workers AI model ID or an AI Gateway model ID compatible with the OpenAI Chat Completions API. An empty string uses the configured or default model.
  final pulumi.Input<String?>? rewriteModel,
  final pulumi.Input<bool?>? rewriteQuery,

  /// Minimum similarity score a chunk must reach to be returned. Defaults to 0.4.
  final pulumi.Input<double?>? scoreThreshold,

  /// The R2 bucket name for r2, the website URL for web-crawler, or the D1 database ID (UUID) for d1. A d1 instance also requires token_id, and the token needs D1 Read permission. The d1 database cannot be changed after creation.
  final pulumi.Input<String?>? source,
  final pulumi.Input<AiSearchInstanceSourceParams?>? sourceParams,
  final pulumi.Input<String?>? status,

  /// Deprecated and ignored during indexing and search; changing it still re-indexes existing files on the next sync. Use indexing*options.file*summary instead.
  final pulumi.Input<bool?>? summarization,

  /// Deprecated and ignored during indexing and search; changing it still re-indexes existing files on the next sync. Use indexing*options.file*summary instead.
  final pulumi.Input<String?>? summarizationModel,

  /// Interval between automatic syncs, in seconds. Allowed values: 900 (15min), 1800 (30min), 3600 (1h), 7200 (2h), 14400 (4h), 21600 (6h), 43200 (12h), 86400 (24h). Defaults to 86400 (24h).
  /// Available values: 900, 1800, 3600, 7200, 14400, 21600, 43200, 86400.
  final pulumi.Input<double?>? syncInterval,
  final pulumi.Input<String?>? systemPromptAisearch,

  /// Deprecated and has no effect. Use indexing*options.file*summary instead.
  final pulumi.Input<String?>? systemPromptIndexSummarization,
  final pulumi.Input<String?>? systemPromptRewriteQuery,
  final pulumi.Input<String?>? tokenId,

  /// Source type. When omitted or null with a non-blank source, HTTP(S) URLs infer web-crawler and existing R2 bucket names infer r2. A missing or blank source without a type uses managed upload-only storage. d1 is never inferred; it indexes the rows returned by source_params.d1.query.
  /// Available values: "r2", "web-crawler", "d1".
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'aiGatewayId': ?aiGatewayId,
      'aiSearchInstanceId': ?aiSearchInstanceId,
      'aisearchModel': ?aisearchModel,
      'cache': ?cache,
      'cacheThreshold': ?cacheThreshold,
      'cacheTtl': ?cacheTtl,
      'chunk': ?chunk,
      'chunkOverlap': ?chunkOverlap,
      'chunkSize': ?chunkSize,
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'customMetadatas':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiSearchInstanceCustomMetadata>,
            List<Map<String, dynamic>>
          >(
            customMetadatas,
            (value) =>
                pulumi.Input.encodeList<
                  AiSearchInstanceCustomMetadata,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'embeddingModel': ?embeddingModel,
      'enable': ?enable,
      'engineVersion': ?engineVersion,
      'fusionMethod': ?fusionMethod,
      'hybridSearchEnabled': ?hybridSearchEnabled,
      'indexMethod':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchInstanceIndexMethod,
            Map<String, dynamic>
          >(indexMethod, (value) => value.toMap()),
      'indexingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchInstanceIndexingOptions,
            Map<String, dynamic>
          >(indexingOptions, (value) => value.toMap()),
      'lastActivity': ?lastActivity,
      'maxNumResults': ?maxNumResults,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchInstanceMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'modifiedAt': ?modifiedAt,
      'modifiedBy': ?modifiedBy,
      'namespace': ?namespace,
      'paused': ?paused,
      'publicEndpointId': ?publicEndpointId,
      'publicEndpointParams':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchInstancePublicEndpointParams,
            Map<String, dynamic>
          >(publicEndpointParams, (value) => value.toMap()),
      'reranking': ?reranking,
      'rerankingModel': ?rerankingModel,
      'retrievalOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchInstanceRetrievalOptions,
            Map<String, dynamic>
          >(retrievalOptions, (value) => value.toMap()),
      'rewriteModel': ?rewriteModel,
      'rewriteQuery': ?rewriteQuery,
      'scoreThreshold': ?scoreThreshold,
      'source': ?source,
      'sourceParams':
          ?pulumi.Input.mapOptionalInputValue<
            AiSearchInstanceSourceParams,
            Map<String, dynamic>
          >(sourceParams, (value) => value.toMap()),
      'status': ?status,
      'summarization': ?summarization,
      'summarizationModel': ?summarizationModel,
      'syncInterval': ?syncInterval,
      'systemPromptAisearch': ?systemPromptAisearch,
      'systemPromptIndexSummarization': ?systemPromptIndexSummarization,
      'systemPromptRewriteQuery': ?systemPromptRewriteQuery,
      'tokenId': ?tokenId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      aiGatewayId: pulumi.decodeOptionalInput(
        map['aiGatewayId'],
        pulumi.decodeString,
      ),
      aiSearchInstanceId: pulumi.decodeOptionalInput(
        map['aiSearchInstanceId'],
        pulumi.decodeString,
      ),
      aisearchModel: pulumi.decodeOptionalInput(
        map['aisearchModel'],
        pulumi.decodeString,
      ),
      cache: pulumi.decodeOptionalInput(map['cache'], pulumi.decodeBool),
      cacheThreshold: pulumi.decodeOptionalInput(
        map['cacheThreshold'],
        pulumi.decodeString,
      ),
      cacheTtl: pulumi.decodeOptionalInput(
        map['cacheTtl'],
        pulumi.decodeNumber,
      ),
      chunk: pulumi.decodeOptionalInput(map['chunk'], pulumi.decodeBool),
      chunkOverlap: pulumi.decodeOptionalInput(
        map['chunkOverlap'],
        pulumi.decodeInt,
      ),
      chunkSize: pulumi.decodeOptionalInput(map['chunkSize'], pulumi.decodeInt),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      customMetadatas: pulumi.decodeOptionalInput(
        map['customMetadatas'],
        (value) => pulumi.decodeObjectList(
          value,
          AiSearchInstanceCustomMetadata.fromMap,
        ),
      ),
      embeddingModel: pulumi.decodeOptionalInput(
        map['embeddingModel'],
        pulumi.decodeString,
      ),
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeNumber,
      ),
      fusionMethod: pulumi.decodeOptionalInput(
        map['fusionMethod'],
        pulumi.decodeString,
      ),
      hybridSearchEnabled: pulumi.decodeOptionalInput(
        map['hybridSearchEnabled'],
        pulumi.decodeBool,
      ),
      indexMethod: pulumi.decodeOptionalObjectInput(
        map['indexMethod'],
        AiSearchInstanceIndexMethod.fromMap,
      ),
      indexingOptions: pulumi.decodeOptionalObjectInput(
        map['indexingOptions'],
        AiSearchInstanceIndexingOptions.fromMap,
      ),
      lastActivity: pulumi.decodeOptionalInput(
        map['lastActivity'],
        pulumi.decodeString,
      ),
      maxNumResults: pulumi.decodeOptionalInput(
        map['maxNumResults'],
        pulumi.decodeInt,
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        AiSearchInstanceMetadata.fromMap,
      ),
      modifiedAt: pulumi.decodeOptionalInput(
        map['modifiedAt'],
        pulumi.decodeString,
      ),
      modifiedBy: pulumi.decodeOptionalInput(
        map['modifiedBy'],
        pulumi.decodeString,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
      paused: pulumi.decodeOptionalInput(map['paused'], pulumi.decodeBool),
      publicEndpointId: pulumi.decodeOptionalInput(
        map['publicEndpointId'],
        pulumi.decodeString,
      ),
      publicEndpointParams: pulumi.decodeOptionalObjectInput(
        map['publicEndpointParams'],
        AiSearchInstancePublicEndpointParams.fromMap,
      ),
      reranking: pulumi.decodeOptionalInput(
        map['reranking'],
        pulumi.decodeBool,
      ),
      rerankingModel: pulumi.decodeOptionalInput(
        map['rerankingModel'],
        pulumi.decodeString,
      ),
      retrievalOptions: pulumi.decodeOptionalObjectInput(
        map['retrievalOptions'],
        AiSearchInstanceRetrievalOptions.fromMap,
      ),
      rewriteModel: pulumi.decodeOptionalInput(
        map['rewriteModel'],
        pulumi.decodeString,
      ),
      rewriteQuery: pulumi.decodeOptionalInput(
        map['rewriteQuery'],
        pulumi.decodeBool,
      ),
      scoreThreshold: pulumi.decodeOptionalInput(
        map['scoreThreshold'],
        pulumi.decodeNumber,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      sourceParams: pulumi.decodeOptionalObjectInput(
        map['sourceParams'],
        AiSearchInstanceSourceParams.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      summarization: pulumi.decodeOptionalInput(
        map['summarization'],
        pulumi.decodeBool,
      ),
      summarizationModel: pulumi.decodeOptionalInput(
        map['summarizationModel'],
        pulumi.decodeString,
      ),
      syncInterval: pulumi.decodeOptionalInput(
        map['syncInterval'],
        pulumi.decodeNumber,
      ),
      systemPromptAisearch: pulumi.decodeOptionalInput(
        map['systemPromptAisearch'],
        pulumi.decodeString,
      ),
      systemPromptIndexSummarization: pulumi.decodeOptionalInput(
        map['systemPromptIndexSummarization'],
        pulumi.decodeString,
      ),
      systemPromptRewriteQuery: pulumi.decodeOptionalInput(
        map['systemPromptRewriteQuery'],
        pulumi.decodeString,
      ),
      tokenId: pulumi.decodeOptionalInput(map['tokenId'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
