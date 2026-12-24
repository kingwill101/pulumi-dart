// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_instances_result_custom_metadata.dart';
import 'get_ai_search_instances_result_index_method.dart';
import 'get_ai_search_instances_result_indexing_options.dart';
import 'get_ai_search_instances_result_metadata.dart';
import 'get_ai_search_instances_result_public_endpoint_params.dart';
import 'get_ai_search_instances_result_retrieval_options.dart';
import 'get_ai_search_instances_result_source_params.dart';

class const GetAiSearchInstancesResult({
  required final pulumi.Input<String> aiGatewayId,
  required final pulumi.Input<String> aisearchModel,
  required final pulumi.Input<bool> cache,

  /// Available values: "super*strict*match", "close*enough", "flexible*friend", "anythingGoes".
  required final pulumi.Input<String> cacheThreshold,

  /// Available values: 600, 1800, 3600, 7200, 21600, 43200, 86400, 172800, 259200, 518400.
  required final pulumi.Input<double> cacheTtl,
  required final pulumi.Input<bool> chunk,
  required final pulumi.Input<double> chunkOverlap,
  required final pulumi.Input<double> chunkSize,
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<String> createdBy,
  required final pulumi.Input<List<GetAiSearchInstancesResultCustomMetadata>>
  customMetadatas,
  required final pulumi.Input<String> embeddingModel,
  required final pulumi.Input<bool> enable,
  required final pulumi.Input<double> engineVersion,

  /// Available values: "max", "rrf".
  required final pulumi.Input<String> fusionMethod,
  required final pulumi.Input<bool> hybridSearchEnabled,
  required final pulumi.Input<String> id,
  required final pulumi.Input<GetAiSearchInstancesResultIndexMethod>
  indexMethod,
  required final pulumi.Input<GetAiSearchInstancesResultIndexingOptions>
  indexingOptions,
  required final pulumi.Input<String> lastActivity,
  required final pulumi.Input<double> maxNumResults,
  required final pulumi.Input<GetAiSearchInstancesResultMetadata> metadata,
  required final pulumi.Input<String> modifiedAt,
  required final pulumi.Input<String> modifiedBy,
  required final pulumi.Input<String> namespace,
  required final pulumi.Input<bool> paused,
  required final pulumi.Input<String> publicEndpointId,
  required final pulumi.Input<GetAiSearchInstancesResultPublicEndpointParams>
  publicEndpointParams,
  required final pulumi.Input<bool> reranking,
  required final pulumi.Input<String> rerankingModel,
  required final pulumi.Input<GetAiSearchInstancesResultRetrievalOptions>
  retrievalOptions,
  required final pulumi.Input<String> rewriteModel,
  required final pulumi.Input<bool> rewriteQuery,
  required final pulumi.Input<double> scoreThreshold,
  required final pulumi.Input<String> source,
  required final pulumi.Input<GetAiSearchInstancesResultSourceParams>
  sourceParams,
  required final pulumi.Input<String> status,

  /// Deprecated and ignored during indexing and search; changing it still re-indexes existing files on the next sync. Use indexing*options.file*summary instead.
  required final pulumi.Input<bool> summarization,

  /// Deprecated and ignored during indexing and search; changing it still re-indexes existing files on the next sync. Use indexing*options.file*summary instead.
  required final pulumi.Input<String> summarizationModel,

  /// Available values: 900, 1800, 3600, 7200, 14400, 21600, 43200, 86400.
  required final pulumi.Input<double> syncInterval,
  required final pulumi.Input<String> systemPromptAisearch,

  /// Deprecated and has no effect. Use indexing*options.file*summary instead.
  required final pulumi.Input<String> systemPromptIndexSummarization,
  required final pulumi.Input<String> systemPromptRewriteQuery,
  required final pulumi.Input<String> tokenId,

  /// Available values: "r2", "web-crawler", "d1".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aiGatewayId': aiGatewayId,
      'aisearchModel': aisearchModel,
      'cache': cache,
      'cacheThreshold': cacheThreshold,
      'cacheTtl': cacheTtl,
      'chunk': chunk,
      'chunkOverlap': chunkOverlap,
      'chunkSize': chunkSize,
      'createdAt': createdAt,
      'createdBy': createdBy,
      'customMetadatas':
          pulumi.Input.mapInputValue<
            List<GetAiSearchInstancesResultCustomMetadata>,
            List<Map<String, dynamic>>
          >(
            customMetadatas,
            (value) =>
                pulumi.Input.encodeList<
                  GetAiSearchInstancesResultCustomMetadata,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'embeddingModel': embeddingModel,
      'enable': enable,
      'engineVersion': engineVersion,
      'fusionMethod': fusionMethod,
      'hybridSearchEnabled': hybridSearchEnabled,
      'id': id,
      'indexMethod':
          pulumi.Input.mapInputValue<
            GetAiSearchInstancesResultIndexMethod,
            Map<String, dynamic>
          >(indexMethod, (value) => value.toMap()),
      'indexingOptions':
          pulumi.Input.mapInputValue<
            GetAiSearchInstancesResultIndexingOptions,
            Map<String, dynamic>
          >(indexingOptions, (value) => value.toMap()),
      'lastActivity': lastActivity,
      'maxNumResults': maxNumResults,
      'metadata':
          pulumi.Input.mapInputValue<
            GetAiSearchInstancesResultMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'modifiedAt': modifiedAt,
      'modifiedBy': modifiedBy,
      'namespace': namespace,
      'paused': paused,
      'publicEndpointId': publicEndpointId,
      'publicEndpointParams':
          pulumi.Input.mapInputValue<
            GetAiSearchInstancesResultPublicEndpointParams,
            Map<String, dynamic>
          >(publicEndpointParams, (value) => value.toMap()),
      'reranking': reranking,
      'rerankingModel': rerankingModel,
      'retrievalOptions':
          pulumi.Input.mapInputValue<
            GetAiSearchInstancesResultRetrievalOptions,
            Map<String, dynamic>
          >(retrievalOptions, (value) => value.toMap()),
      'rewriteModel': rewriteModel,
      'rewriteQuery': rewriteQuery,
      'scoreThreshold': scoreThreshold,
      'source': source,
      'sourceParams':
          pulumi.Input.mapInputValue<
            GetAiSearchInstancesResultSourceParams,
            Map<String, dynamic>
          >(sourceParams, (value) => value.toMap()),
      'status': status,
      'summarization': summarization,
      'summarizationModel': summarizationModel,
      'syncInterval': syncInterval,
      'systemPromptAisearch': systemPromptAisearch,
      'systemPromptIndexSummarization': systemPromptIndexSummarization,
      'systemPromptRewriteQuery': systemPromptRewriteQuery,
      'tokenId': tokenId,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aiGatewayId: pulumi.decodeInput(map['aiGatewayId'], pulumi.decodeString),
      aisearchModel: pulumi.decodeInput(
        map['aisearchModel'],
        pulumi.decodeString,
      ),
      cache: pulumi.decodeInput(map['cache'], pulumi.decodeBool),
      cacheThreshold: pulumi.decodeInput(
        map['cacheThreshold'],
        pulumi.decodeString,
      ),
      cacheTtl: pulumi.decodeInput(map['cacheTtl'], pulumi.decodeNumber),
      chunk: pulumi.decodeInput(map['chunk'], pulumi.decodeBool),
      chunkOverlap: pulumi.decodeInput(
        map['chunkOverlap'],
        pulumi.decodeNumber,
      ),
      chunkSize: pulumi.decodeInput(map['chunkSize'], pulumi.decodeNumber),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeInput(map['createdBy'], pulumi.decodeString),
      customMetadatas: pulumi.decodeInput(
        map['customMetadatas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAiSearchInstancesResultCustomMetadata.fromMap,
        ),
      ),
      embeddingModel: pulumi.decodeInput(
        map['embeddingModel'],
        pulumi.decodeString,
      ),
      enable: pulumi.decodeInput(map['enable'], pulumi.decodeBool),
      engineVersion: pulumi.decodeInput(
        map['engineVersion'],
        pulumi.decodeNumber,
      ),
      fusionMethod: pulumi.decodeInput(
        map['fusionMethod'],
        pulumi.decodeString,
      ),
      hybridSearchEnabled: pulumi.decodeInput(
        map['hybridSearchEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      indexMethod: pulumi.decodeObjectInput(
        map['indexMethod'],
        GetAiSearchInstancesResultIndexMethod.fromMap,
      ),
      indexingOptions: pulumi.decodeObjectInput(
        map['indexingOptions'],
        GetAiSearchInstancesResultIndexingOptions.fromMap,
      ),
      lastActivity: pulumi.decodeInput(
        map['lastActivity'],
        pulumi.decodeString,
      ),
      maxNumResults: pulumi.decodeInput(
        map['maxNumResults'],
        pulumi.decodeNumber,
      ),
      metadata: pulumi.decodeObjectInput(
        map['metadata'],
        GetAiSearchInstancesResultMetadata.fromMap,
      ),
      modifiedAt: pulumi.decodeInput(map['modifiedAt'], pulumi.decodeString),
      modifiedBy: pulumi.decodeInput(map['modifiedBy'], pulumi.decodeString),
      namespace: pulumi.decodeInput(map['namespace'], pulumi.decodeString),
      paused: pulumi.decodeInput(map['paused'], pulumi.decodeBool),
      publicEndpointId: pulumi.decodeInput(
        map['publicEndpointId'],
        pulumi.decodeString,
      ),
      publicEndpointParams: pulumi.decodeObjectInput(
        map['publicEndpointParams'],
        GetAiSearchInstancesResultPublicEndpointParams.fromMap,
      ),
      reranking: pulumi.decodeInput(map['reranking'], pulumi.decodeBool),
      rerankingModel: pulumi.decodeInput(
        map['rerankingModel'],
        pulumi.decodeString,
      ),
      retrievalOptions: pulumi.decodeObjectInput(
        map['retrievalOptions'],
        GetAiSearchInstancesResultRetrievalOptions.fromMap,
      ),
      rewriteModel: pulumi.decodeInput(
        map['rewriteModel'],
        pulumi.decodeString,
      ),
      rewriteQuery: pulumi.decodeInput(map['rewriteQuery'], pulumi.decodeBool),
      scoreThreshold: pulumi.decodeInput(
        map['scoreThreshold'],
        pulumi.decodeNumber,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      sourceParams: pulumi.decodeObjectInput(
        map['sourceParams'],
        GetAiSearchInstancesResultSourceParams.fromMap,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      summarization: pulumi.decodeInput(
        map['summarization'],
        pulumi.decodeBool,
      ),
      summarizationModel: pulumi.decodeInput(
        map['summarizationModel'],
        pulumi.decodeString,
      ),
      syncInterval: pulumi.decodeInput(
        map['syncInterval'],
        pulumi.decodeNumber,
      ),
      systemPromptAisearch: pulumi.decodeInput(
        map['systemPromptAisearch'],
        pulumi.decodeString,
      ),
      systemPromptIndexSummarization: pulumi.decodeInput(
        map['systemPromptIndexSummarization'],
        pulumi.decodeString,
      ),
      systemPromptRewriteQuery: pulumi.decodeInput(
        map['systemPromptRewriteQuery'],
        pulumi.decodeString,
      ),
      tokenId: pulumi.decodeInput(map['tokenId'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
