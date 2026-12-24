// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1alpha_engine_chat_engine_config_response.dart';
import 'google_cloud_discoveryengine_v1alpha_engine_chat_engine_metadata_response.dart';
import 'google_cloud_discoveryengine_v1alpha_engine_common_config_response.dart';
import 'google_cloud_discoveryengine_v1alpha_engine_media_recommendation_engine_config_response.dart';
import 'google_cloud_discoveryengine_v1alpha_engine_recommendation_metadata_response.dart';
import 'google_cloud_discoveryengine_v1alpha_engine_search_engine_config_response.dart';

/// Result data returned by getEngine.
class const GetEngineResult({
  /// Configurations for the Chat Engine. Only applicable if solution_type is SOLUTION_TYPE_CHAT.
  final GoogleCloudDiscoveryengineV1alphaEngineChatEngineConfigResponse?
  chatEngineConfig,

  /// Additional information of the Chat Engine. Only applicable if solution_type is SOLUTION_TYPE_CHAT.
  final GoogleCloudDiscoveryengineV1alphaEngineChatEngineMetadataResponse?
  chatEngineMetadata,

  /// Common config spec that specifies the metadata of the engine.
  final GoogleCloudDiscoveryengineV1alphaEngineCommonConfigResponse?
  commonConfig,

  /// Timestamp the Recommendation Engine was created at.
  final String? createTime,

  /// The data stores associated with this engine. For SOLUTION_TYPE_SEARCH and SOLUTION_TYPE_RECOMMENDATION type of engines, they can only associate with at most one data store. If solution_type is SOLUTION_TYPE_CHAT, multiple DataStores in the same Collection can be associated here. Note that when used in CreateEngineRequest, one DataStore id must be provided as the system will use it for necessary intializations.
  final List<String>? dataStoreIds,

  /// The display name of the engine. Should be human readable. UTF-8 encoded string with limit of 1024 characters.
  final String? displayName,

  /// The industry vertical that the engine registers. The restriction of the Engine industry vertical is based on DataStore: If unspecified, default to `GENERIC`. Vertical on Engine has to match vertical of the DataStore liniked to the engine.
  final String? industryVertical,

  /// Configurations for the Media Engine. Only applicable on the data stores with solution_type SOLUTION_TYPE_RECOMMENDATION and IndustryVertical.MEDIA vertical.
  final GoogleCloudDiscoveryengineV1alphaEngineMediaRecommendationEngineConfigResponse?
  mediaRecommendationEngineConfig,

  /// Immutable. The fully qualified resource name of the engine. This field must be a UTF-8 encoded string with a length limit of 1024 characters. Format: `projects/{project_number}/locations/{location}/collections/{collection}/engines/{engine}` engine should be 1-63 characters, and valid characters are /a-z0-9*/. Otherwise, an INVALID_ARGUMENT error is returned.
  final String? name,

  /// Additional information of a recommendation engine. Only applicable if solution_type is SOLUTION_TYPE_RECOMMENDATION.
  final GoogleCloudDiscoveryengineV1alphaEngineRecommendationMetadataResponse?
  recommendationMetadata,

  /// Configurations for the Search Engine. Only applicable if solution_type is SOLUTION_TYPE_SEARCH.
  final GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigResponse?
  searchEngineConfig,

  /// Additional config specs for a `similar-items` engine.
  final Map<String, dynamic>? similarDocumentsConfig,

  /// The solutions of the engine.
  final String? solutionType,

  /// Timestamp the Recommendation Engine was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chatEngineConfig': ?chatEngineConfig?.toMap(),
      'chatEngineMetadata': ?chatEngineMetadata?.toMap(),
      'commonConfig': ?commonConfig?.toMap(),
      'createTime': ?createTime,
      'dataStoreIds': ?dataStoreIds,
      'displayName': ?displayName,
      'industryVertical': ?industryVertical,
      'mediaRecommendationEngineConfig': ?mediaRecommendationEngineConfig
          ?.toMap(),
      'name': ?name,
      'recommendationMetadata': ?recommendationMetadata?.toMap(),
      'searchEngineConfig': ?searchEngineConfig?.toMap(),
      'similarDocumentsConfig': ?similarDocumentsConfig,
      'solutionType': ?solutionType,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chatEngineConfig: pulumi.decodeNullableObject(
        map['chatEngineConfig'],
        GoogleCloudDiscoveryengineV1alphaEngineChatEngineConfigResponse.fromMap,
      ),
      chatEngineMetadata: pulumi.decodeNullableObject(
        map['chatEngineMetadata'],
        GoogleCloudDiscoveryengineV1alphaEngineChatEngineMetadataResponse
            .fromMap,
      ),
      commonConfig: pulumi.decodeNullableObject(
        map['commonConfig'],
        GoogleCloudDiscoveryengineV1alphaEngineCommonConfigResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataStoreIds: pulumi.decodeOptional(
        map['dataStoreIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      industryVertical: pulumi.decodeOptional(
        map['industryVertical'],
        pulumi.decodeString,
      ),
      mediaRecommendationEngineConfig: pulumi.decodeNullableObject(
        map['mediaRecommendationEngineConfig'],
        GoogleCloudDiscoveryengineV1alphaEngineMediaRecommendationEngineConfigResponse
            .fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      recommendationMetadata: pulumi.decodeNullableObject(
        map['recommendationMetadata'],
        GoogleCloudDiscoveryengineV1alphaEngineRecommendationMetadataResponse
            .fromMap,
      ),
      searchEngineConfig: pulumi.decodeNullableObject(
        map['searchEngineConfig'],
        GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfigResponse
            .fromMap,
      ),
      similarDocumentsConfig: pulumi.decodeOptional(
        map['similarDocumentsConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      solutionType: pulumi.decodeOptional(
        map['solutionType'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
