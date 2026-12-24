// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recommendation_engine_media_recommendation_engine_config_engine_features_config_most_popular_config.dart';
import 'recommendation_engine_media_recommendation_engine_config_engine_features_config_recommended_for_you_config.dart';

class const RecommendationEngineMediaRecommendationEngineConfigEngineFeaturesConfig({
  /// Feature configurations that are required for creating a Most Popular engine.
  /// Structure is documented below.
  final pulumi.Input<
    RecommendationEngineMediaRecommendationEngineConfigEngineFeaturesConfigMostPopularConfig?
  >?
  mostPopularConfig,

  /// Additional feature configurations for creating a `recommended-for-you` engine.
  /// Structure is documented below.
  final pulumi.Input<
    RecommendationEngineMediaRecommendationEngineConfigEngineFeaturesConfigRecommendedForYouConfig?
  >?
  recommendedForYouConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mostPopularConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RecommendationEngineMediaRecommendationEngineConfigEngineFeaturesConfigMostPopularConfig,
            Map<String, dynamic>
          >(mostPopularConfig, (value) => value.toMap()),
      'recommendedForYouConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RecommendationEngineMediaRecommendationEngineConfigEngineFeaturesConfigRecommendedForYouConfig,
            Map<String, dynamic>
          >(recommendedForYouConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mostPopularConfig: pulumi.decodeOptionalObjectInput(
        map['mostPopularConfig'],
        RecommendationEngineMediaRecommendationEngineConfigEngineFeaturesConfigMostPopularConfig
            .fromMap,
      ),
      recommendedForYouConfig: pulumi.decodeOptionalObjectInput(
        map['recommendedForYouConfig'],
        RecommendationEngineMediaRecommendationEngineConfigEngineFeaturesConfigRecommendedForYouConfig
            .fromMap,
      ),
    );
  }
}
