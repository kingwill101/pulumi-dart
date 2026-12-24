import 'package:pulumi/pulumi.dart' as pulumi;

/// The training state that the engine is in (e.g. `TRAINING` or `PAUSED`). Since part of the cost of running the service is frequency of training - this can be used to determine when to train engine in order to control cost. If not specified: the default value for `CreateEngine` method is `TRAINING`. The default value for `UpdateEngine` method is to keep the state the same as before.
enum GoogleCloudDiscoveryengineV1alphaEngineMediaRecommendationEngineConfigTrainingState(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  trainingStateUnspecified("TRAINING_STATE_UNSPECIFIED"),
  paused("PAUSED"),
  training("TRAINING");

  static GoogleCloudDiscoveryengineV1alphaEngineMediaRecommendationEngineConfigTrainingState
  fromValue(String value) => switch (value) {
    "TRAINING_STATE_UNSPECIFIED" => .trainingStateUnspecified,
    "PAUSED" => .paused,
    "TRAINING" => .training,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDiscoveryengineV1alphaEngineMediaRecommendationEngineConfigTrainingState value: $value',
    ),
  };
}
