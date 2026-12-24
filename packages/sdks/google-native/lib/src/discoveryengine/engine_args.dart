// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'engine_industry_vertical.dart';
import 'engine_solution_type.dart';
import 'google_cloud_discoveryengine_v1alpha_engine_chat_engine_config.dart';
import 'google_cloud_discoveryengine_v1alpha_engine_common_config.dart';
import 'google_cloud_discoveryengine_v1alpha_engine_media_recommendation_engine_config.dart';
import 'google_cloud_discoveryengine_v1alpha_engine_search_engine_config.dart';

/// {@template pulumi_discoveryengine_v1alpha_engine_args_doc}
/// The set of arguments for Engine.
/// {@endtemplate}
/// {@macro pulumi_discoveryengine_v1alpha_engine_args_doc}
class const EngineArgs({
  /// Configurations for the Chat Engine. Only applicable if solution_type is SOLUTION_TYPE_CHAT.
  final pulumi.Input<GoogleCloudDiscoveryengineV1alphaEngineChatEngineConfig?>?
  chatEngineConfig,
  required final pulumi.Input<String> collectionId,

  /// Common config spec that specifies the metadata of the engine.
  final pulumi.Input<GoogleCloudDiscoveryengineV1alphaEngineCommonConfig?>?
  commonConfig,

  /// The data stores associated with this engine. For SOLUTION_TYPE_SEARCH and SOLUTION_TYPE_RECOMMENDATION type of engines, they can only associate with at most one data store. If solution_type is SOLUTION_TYPE_CHAT, multiple DataStores in the same Collection can be associated here. Note that when used in CreateEngineRequest, one DataStore id must be provided as the system will use it for necessary intializations.
  final pulumi.Input<List<String>?>? dataStoreIds,

  /// The display name of the engine. Should be human readable. UTF-8 encoded string with limit of 1024 characters.
  required final pulumi.Input<String> displayName,

  /// Required. The ID to use for the Engine, which will become the final component of the Engine's resource name. This field must conform to [RFC-1034](https://tools.ietf.org/html/rfc1034) standard with a length limit of 63 characters. Otherwise, an INVALID_ARGUMENT error is returned.
  required final pulumi.Input<String> engineId,

  /// The industry vertical that the engine registers. The restriction of the Engine industry vertical is based on DataStore: If unspecified, default to `GENERIC`. Vertical on Engine has to match vertical of the DataStore liniked to the engine.
  final pulumi.Input<EngineIndustryVertical?>? industryVertical,
  final pulumi.Input<String?>? location,

  /// Configurations for the Media Engine. Only applicable on the data stores with solution_type SOLUTION_TYPE_RECOMMENDATION and IndustryVertical.MEDIA vertical.
  final pulumi.Input<
    GoogleCloudDiscoveryengineV1alphaEngineMediaRecommendationEngineConfig?
  >?
  mediaRecommendationEngineConfig,

  /// Immutable. The fully qualified resource name of the engine. This field must be a UTF-8 encoded string with a length limit of 1024 characters. Format: `projects/{project_number}/locations/{location}/collections/{collection}/engines/{engine}` engine should be 1-63 characters, and valid characters are /a-z0-9*/. Otherwise, an INVALID_ARGUMENT error is returned.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Configurations for the Search Engine. Only applicable if solution_type is SOLUTION_TYPE_SEARCH.
  final pulumi.Input<
    GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfig?
  >?
  searchEngineConfig,

  /// Additional config specs for a `similar-items` engine.
  final pulumi.Input<Map<String, dynamic>?>? similarDocumentsConfig,

  /// The solutions of the engine.
  required final pulumi.Input<EngineSolutionType> solutionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chatEngineConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDiscoveryengineV1alphaEngineChatEngineConfig,
            Map<String, dynamic>
          >(chatEngineConfig, (value) => value.toMap()),
      'collectionId': collectionId,
      'commonConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDiscoveryengineV1alphaEngineCommonConfig,
            Map<String, dynamic>
          >(commonConfig, (value) => value.toMap()),
      'dataStoreIds': ?dataStoreIds,
      'displayName': displayName,
      'engineId': engineId,
      'industryVertical':
          ?pulumi.Input.mapOptionalInputValue<EngineIndustryVertical, String>(
            industryVertical,
            (value) => value.wireValue,
          ),
      'location': ?location,
      'mediaRecommendationEngineConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDiscoveryengineV1alphaEngineMediaRecommendationEngineConfig,
            Map<String, dynamic>
          >(mediaRecommendationEngineConfig, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'searchEngineConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfig,
            Map<String, dynamic>
          >(searchEngineConfig, (value) => value.toMap()),
      'similarDocumentsConfig': ?similarDocumentsConfig,
      'solutionType': pulumi.Input.mapInputValue<EngineSolutionType, String>(
        solutionType,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chatEngineConfig: pulumi.decodeOptionalObjectInput(
        map['chatEngineConfig'],
        GoogleCloudDiscoveryengineV1alphaEngineChatEngineConfig.fromMap,
      ),
      collectionId: pulumi.decodeInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      commonConfig: pulumi.decodeOptionalObjectInput(
        map['commonConfig'],
        GoogleCloudDiscoveryengineV1alphaEngineCommonConfig.fromMap,
      ),
      dataStoreIds: pulumi.decodeOptionalInput(
        map['dataStoreIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      engineId: pulumi.decodeInput(map['engineId'], pulumi.decodeString),
      industryVertical: pulumi.decodeEnumOptionalInput(
        map['industryVertical'],
        EngineIndustryVertical.fromValue,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mediaRecommendationEngineConfig: pulumi.decodeOptionalObjectInput(
        map['mediaRecommendationEngineConfig'],
        GoogleCloudDiscoveryengineV1alphaEngineMediaRecommendationEngineConfig
            .fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      searchEngineConfig: pulumi.decodeOptionalObjectInput(
        map['searchEngineConfig'],
        GoogleCloudDiscoveryengineV1alphaEngineSearchEngineConfig.fromMap,
      ),
      similarDocumentsConfig: pulumi.decodeOptionalInput(
        map['similarDocumentsConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      solutionType: pulumi.decodeEnumInput(
        map['solutionType'],
        EngineSolutionType.fromValue,
      ),
    );
  }
}
