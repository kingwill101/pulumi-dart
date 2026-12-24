// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recommendation_engine_common_config.dart';
import 'recommendation_engine_media_recommendation_engine_config.dart';

/// {@template pulumi_discoveryengine_recommendation_engine_recommendation_engine_args_doc}
/// The set of arguments for RecommendationEngine.
/// {@endtemplate}
/// {@macro pulumi_discoveryengine_recommendation_engine_recommendation_engine_args_doc}
class const RecommendationEngineArgs({
  /// Common config spec that specifies the metadata of the engine.
  /// Structure is documented below.
  final pulumi.Input<RecommendationEngineCommonConfig?>? commonConfig,

  /// The data stores associated with this engine. For SOLUTION_TYPE_RECOMMENDATION type of engines, they can only associate with at most one data store.
  required final pulumi.Input<List<String>> dataStoreIds,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// Required. The display name of the engine. Should be human readable. UTF-8 encoded string with limit of 1024 characters.
  required final pulumi.Input<String> displayName,

  /// Unique ID to use for Recommendation Engine.
  required final pulumi.Input<String> engineId,

  /// The industry vertical that the engine registers. The restriction of the Engine industry vertical is based on DataStore: If unspecified, default to GENERIC. Vertical on Engine has to match vertical of the DataStore liniked to the engine.
  /// Default value is `GENERIC`.
  /// Possible values are: `GENERIC`, `MEDIA`.
  final pulumi.Input<String?>? industryVertical,

  /// The geographic location where the data store should reside. The value can
  /// only be one of "global", "us" and "eu".
  required final pulumi.Input<String> location,

  /// Configurations for a Media Recommendation Engine. Only applicable on the data stores
  /// with SOLUTION_TYPE_RECOMMENDATION solution type and MEDIA industry vertical.
  /// Structure is documented below.
  final pulumi.Input<RecommendationEngineMediaRecommendationEngineConfig?>?
  mediaRecommendationEngineConfig,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commonConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RecommendationEngineCommonConfig,
            Map<String, dynamic>
          >(commonConfig, (value) => value.toMap()),
      'dataStoreIds': dataStoreIds,
      'deletionPolicy': ?deletionPolicy,
      'displayName': displayName,
      'engineId': engineId,
      'industryVertical': ?industryVertical,
      'location': location,
      'mediaRecommendationEngineConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RecommendationEngineMediaRecommendationEngineConfig,
            Map<String, dynamic>
          >(mediaRecommendationEngineConfig, (value) => value.toMap()),
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commonConfig: pulumi.decodeOptionalObjectInput(
        map['commonConfig'],
        RecommendationEngineCommonConfig.fromMap,
      ),
      dataStoreIds: pulumi.decodeInput(
        map['dataStoreIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      engineId: pulumi.decodeInput(map['engineId'], pulumi.decodeString),
      industryVertical: pulumi.decodeOptionalInput(
        map['industryVertical'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      mediaRecommendationEngineConfig: pulumi.decodeOptionalObjectInput(
        map['mediaRecommendationEngineConfig'],
        RecommendationEngineMediaRecommendationEngineConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
