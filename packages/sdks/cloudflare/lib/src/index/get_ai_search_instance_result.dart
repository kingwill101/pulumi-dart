// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_search_instance_custom_metadata.dart';
import 'get_ai_search_instance_filter.dart';
import 'get_ai_search_instance_index_method.dart';
import 'get_ai_search_instance_indexing_options.dart';
import 'get_ai_search_instance_metadata.dart';
import 'get_ai_search_instance_public_endpoint_params.dart';
import 'get_ai_search_instance_retrieval_options.dart';
import 'get_ai_search_instance_source_params.dart';

/// Result data returned by getAiSearchInstance.
class const GetAiSearchInstanceResult({
  final String? accountId,
  final String? aiGatewayId,

  /// A Workers AI model ID or an AI Gateway model ID compatible with the OpenAI Chat Completions API. An empty string uses the configured or default model.
  final String? aisearchModel,
  final bool? cache,

  /// Available values: "super*strict*match", "close*enough", "flexible*friend", "anythingGoes".
  final String? cacheThreshold,

  /// Cache entry TTL in seconds. Allowed values: 600 (10min), 1800 (30min), 3600 (1h), 7200 (2h), 21600 (6h), 43200 (12h), 86400 (24h), 172800 (48h), 259200 (72h), 518400 (6d).
  /// Available values: 600, 1800, 3600, 7200, 21600, 43200, 86400, 172800, 259200, 518400.
  final double? cacheTtl,
  final int? chunkOverlap,
  final int? chunkSize,
  final String? createdAt,
  final String? createdBy,
  final List<GetAiSearchInstanceCustomMetadata>? customMetadatas,
  final String? embeddingModel,
  final bool? enable,
  final double? engineVersion,
  final GetAiSearchInstanceFilter? filter,

  /// Available values: "max", "rrf".
  final String? fusionMethod,

  /// Deprecated — use indexMethod instead. Defaults to true for new instances; set false to create a vector-only instance.
  final bool? hybridSearchEnabled,

  /// The ID of this resource.
  final String? id,

  /// Controls which storage backends indexing uses. Defaults to vector and keyword indexing for new instances. When set, both vector and keyword are required.
  final GetAiSearchInstanceIndexMethod? indexMethod,
  final GetAiSearchInstanceIndexingOptions? indexingOptions,
  final String? lastActivity,
  final int? maxNumResults,
  final GetAiSearchInstanceMetadata? metadata,
  final String? modifiedAt,
  final String? modifiedBy,
  final String? namespace,
  final bool? paused,
  final String? publicEndpointId,
  final GetAiSearchInstancePublicEndpointParams? publicEndpointParams,
  final bool? reranking,
  final String? rerankingModel,
  final GetAiSearchInstanceRetrievalOptions? retrievalOptions,

  /// A Workers AI model ID or an AI Gateway model ID compatible with the OpenAI Chat Completions API. An empty string uses the configured or default model.
  final String? rewriteModel,
  final bool? rewriteQuery,

  /// Minimum similarity score a chunk must reach to be returned. Defaults to 0.4.
  final double? scoreThreshold,

  /// The R2 bucket name for r2, the website URL for web-crawler, or the D1 database ID (UUID) for d1. A d1 instance also requires token_id, and the token needs D1 Read permission. The d1 database cannot be changed after creation.
  final String? source,
  final GetAiSearchInstanceSourceParams? sourceParams,
  final String? status,

  /// Interval between automatic syncs, in seconds. Allowed values: 900 (15min), 1800 (30min), 3600 (1h), 7200 (2h), 14400 (4h), 21600 (6h), 43200 (12h), 86400 (24h). Defaults to 86400 (24h).
  /// Available values: 900, 1800, 3600, 7200, 14400, 21600, 43200, 86400.
  final double? syncInterval,
  final String? tokenId,

  /// Source type. When omitted or null with a non-blank source, HTTP(S) URLs infer web-crawler and existing R2 bucket names infer r2. A missing or blank source without a type uses managed upload-only storage. d1 is never inferred; it indexes the rows returned by source_params.d1.query.
  /// Available values: "r2", "web-crawler", "d1".
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'aiGatewayId': ?aiGatewayId,
      'aisearchModel': ?aisearchModel,
      'cache': ?cache,
      'cacheThreshold': ?cacheThreshold,
      'cacheTtl': ?cacheTtl,
      'chunkOverlap': ?chunkOverlap,
      'chunkSize': ?chunkSize,
      'createdAt': ?createdAt,
      'createdBy': ?createdBy,
      'customMetadatas': ?switch (customMetadatas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAiSearchInstanceCustomMetadata,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'embeddingModel': ?embeddingModel,
      'enable': ?enable,
      'engineVersion': ?engineVersion,
      'filter': ?filter?.toMap(),
      'fusionMethod': ?fusionMethod,
      'hybridSearchEnabled': ?hybridSearchEnabled,
      'id': ?id,
      'indexMethod': ?indexMethod?.toMap(),
      'indexingOptions': ?indexingOptions?.toMap(),
      'lastActivity': ?lastActivity,
      'maxNumResults': ?maxNumResults,
      'metadata': ?metadata?.toMap(),
      'modifiedAt': ?modifiedAt,
      'modifiedBy': ?modifiedBy,
      'namespace': ?namespace,
      'paused': ?paused,
      'publicEndpointId': ?publicEndpointId,
      'publicEndpointParams': ?publicEndpointParams?.toMap(),
      'reranking': ?reranking,
      'rerankingModel': ?rerankingModel,
      'retrievalOptions': ?retrievalOptions?.toMap(),
      'rewriteModel': ?rewriteModel,
      'rewriteQuery': ?rewriteQuery,
      'scoreThreshold': ?scoreThreshold,
      'source': ?source,
      'sourceParams': ?sourceParams?.toMap(),
      'status': ?status,
      'syncInterval': ?syncInterval,
      'tokenId': ?tokenId,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      aiGatewayId: pulumi.decodeOptional(
        map['aiGatewayId'],
        pulumi.decodeString,
      ),
      aisearchModel: pulumi.decodeOptional(
        map['aisearchModel'],
        pulumi.decodeString,
      ),
      cache: pulumi.decodeOptional(map['cache'], pulumi.decodeBool),
      cacheThreshold: pulumi.decodeOptional(
        map['cacheThreshold'],
        pulumi.decodeString,
      ),
      cacheTtl: pulumi.decodeOptional(map['cacheTtl'], pulumi.decodeNumber),
      chunkOverlap: pulumi.decodeOptional(
        map['chunkOverlap'],
        pulumi.decodeInt,
      ),
      chunkSize: pulumi.decodeOptional(map['chunkSize'], pulumi.decodeInt),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      createdBy: pulumi.decodeOptional(map['createdBy'], pulumi.decodeString),
      customMetadatas: pulumi.decodeOptional(
        map['customMetadatas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAiSearchInstanceCustomMetadata.fromMap,
        ),
      ),
      embeddingModel: pulumi.decodeOptional(
        map['embeddingModel'],
        pulumi.decodeString,
      ),
      enable: pulumi.decodeOptional(map['enable'], pulumi.decodeBool),
      engineVersion: pulumi.decodeOptional(
        map['engineVersion'],
        pulumi.decodeNumber,
      ),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetAiSearchInstanceFilter.fromMap,
      ),
      fusionMethod: pulumi.decodeOptional(
        map['fusionMethod'],
        pulumi.decodeString,
      ),
      hybridSearchEnabled: pulumi.decodeOptional(
        map['hybridSearchEnabled'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      indexMethod: pulumi.decodeNullableObject(
        map['indexMethod'],
        GetAiSearchInstanceIndexMethod.fromMap,
      ),
      indexingOptions: pulumi.decodeNullableObject(
        map['indexingOptions'],
        GetAiSearchInstanceIndexingOptions.fromMap,
      ),
      lastActivity: pulumi.decodeOptional(
        map['lastActivity'],
        pulumi.decodeString,
      ),
      maxNumResults: pulumi.decodeOptional(
        map['maxNumResults'],
        pulumi.decodeInt,
      ),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        GetAiSearchInstanceMetadata.fromMap,
      ),
      modifiedAt: pulumi.decodeOptional(map['modifiedAt'], pulumi.decodeString),
      modifiedBy: pulumi.decodeOptional(map['modifiedBy'], pulumi.decodeString),
      namespace: pulumi.decodeOptional(map['namespace'], pulumi.decodeString),
      paused: pulumi.decodeOptional(map['paused'], pulumi.decodeBool),
      publicEndpointId: pulumi.decodeOptional(
        map['publicEndpointId'],
        pulumi.decodeString,
      ),
      publicEndpointParams: pulumi.decodeNullableObject(
        map['publicEndpointParams'],
        GetAiSearchInstancePublicEndpointParams.fromMap,
      ),
      reranking: pulumi.decodeOptional(map['reranking'], pulumi.decodeBool),
      rerankingModel: pulumi.decodeOptional(
        map['rerankingModel'],
        pulumi.decodeString,
      ),
      retrievalOptions: pulumi.decodeNullableObject(
        map['retrievalOptions'],
        GetAiSearchInstanceRetrievalOptions.fromMap,
      ),
      rewriteModel: pulumi.decodeOptional(
        map['rewriteModel'],
        pulumi.decodeString,
      ),
      rewriteQuery: pulumi.decodeOptional(
        map['rewriteQuery'],
        pulumi.decodeBool,
      ),
      scoreThreshold: pulumi.decodeOptional(
        map['scoreThreshold'],
        pulumi.decodeNumber,
      ),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      sourceParams: pulumi.decodeNullableObject(
        map['sourceParams'],
        GetAiSearchInstanceSourceParams.fromMap,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      syncInterval: pulumi.decodeOptional(
        map['syncInterval'],
        pulumi.decodeNumber,
      ),
      tokenId: pulumi.decodeOptional(map['tokenId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
