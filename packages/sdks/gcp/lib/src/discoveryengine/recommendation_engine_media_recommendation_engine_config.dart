// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'recommendation_engine_media_recommendation_engine_config_engine_features_config.dart';
import 'recommendation_engine_media_recommendation_engine_config_optimization_objective_config.dart';

class const RecommendationEngineMediaRecommendationEngineConfig({
  /// More feature configs of the selected engine type.
  /// Structure is documented below.
  final pulumi.Input<
    RecommendationEngineMediaRecommendationEngineConfigEngineFeaturesConfig?
  >?
  engineFeaturesConfig,

  /// The optimization objective. e.g., `cvr`.
  /// This field together with MediaRecommendationEngineConfig.type describes
  /// engine metadata to use to control engine training and serving.
  /// Currently supported values: `ctr`, `cvr`.
  /// If not specified, we choose default based on engine type. Default depends on type of recommendation:
  /// `recommended-for-you` =&gt; `ctr`
  /// `others-you-may-like` =&gt; `ctr`
  final pulumi.Input<String?>? optimizationObjective,

  /// Name and value of the custom threshold for cvr optimization_objective.
  /// For targetField `watch-time`, targetFieldValue must be an integer
  /// value indicating the media progress time in seconds between (0, 86400]
  /// (excludes 0, includes 86400) (e.g., 90).
  /// For targetField `watch-percentage`, the targetFieldValue must be a
  /// valid float value between (0, 1.0] (excludes 0, includes 1.0) (e.g., 0.5).
  /// Structure is documented below.
  final pulumi.Input<
    RecommendationEngineMediaRecommendationEngineConfigOptimizationObjectiveConfig?
  >?
  optimizationObjectiveConfig,

  /// The training state that the engine is in (e.g. `TRAINING` or `PAUSED`).
  /// Since part of the cost of running the service
  /// is frequency of training - this can be used to determine when to train
  /// engine in order to control cost. If not specified: the default value for
  /// `CreateEngine` method is `TRAINING`. The default value for
  /// `UpdateEngine` method is to keep the state the same as before.
  /// Possible values are: `PAUSED`, `TRAINING`.
  final pulumi.Input<String?>? trainingState,

  /// The type of engine. e.g., `recommended-for-you`.
  /// This field together with MediaRecommendationEngineConfig.optimizationObjective describes
  /// engine metadata to use to control engine training and serving.
  /// Currently supported values: `recommended-for-you`, `others-you-may-like`,
  /// `more-like-this`, `most-popular-items`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engineFeaturesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RecommendationEngineMediaRecommendationEngineConfigEngineFeaturesConfig,
            Map<String, dynamic>
          >(engineFeaturesConfig, (value) => value.toMap()),
      'optimizationObjective': ?optimizationObjective,
      'optimizationObjectiveConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RecommendationEngineMediaRecommendationEngineConfigOptimizationObjectiveConfig,
            Map<String, dynamic>
          >(optimizationObjectiveConfig, (value) => value.toMap()),
      'trainingState': ?trainingState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engineFeaturesConfig: pulumi.decodeOptionalObjectInput(
        map['engineFeaturesConfig'],
        RecommendationEngineMediaRecommendationEngineConfigEngineFeaturesConfig
            .fromMap,
      ),
      optimizationObjective: pulumi.decodeOptionalInput(
        map['optimizationObjective'],
        pulumi.decodeString,
      ),
      optimizationObjectiveConfig: pulumi.decodeOptionalObjectInput(
        map['optimizationObjectiveConfig'],
        RecommendationEngineMediaRecommendationEngineConfigOptimizationObjectiveConfig
            .fromMap,
      ),
      trainingState: pulumi.decodeOptionalInput(
        map['trainingState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
