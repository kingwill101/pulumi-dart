import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum for all forecasting models supported by AutoML.
enum ForecastingModels(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  autoArima("AutoArima"),
  prophet("Prophet"),
  naive("Naive"),
  seasonalNaive("SeasonalNaive"),
  average("Average"),
  seasonalAverage("SeasonalAverage"),
  exponentialSmoothing("ExponentialSmoothing"),
  arimax("Arimax"),
  tCNForecaster("TCNForecaster"),
  elasticNet("ElasticNet"),
  gradientBoosting("GradientBoosting"),
  decisionTree("DecisionTree"),
  kNN("KNN"),
  lassoLars("LassoLars"),
  sGD("SGD"),
  randomForest("RandomForest"),
  extremeRandomTrees("ExtremeRandomTrees"),
  lightGBM("LightGBM"),
  xGBoostRegressor("XGBoostRegressor");

  static ForecastingModels fromValue(String value) => switch (value) {
    "AutoArima" => .autoArima,
    "Prophet" => .prophet,
    "Naive" => .naive,
    "SeasonalNaive" => .seasonalNaive,
    "Average" => .average,
    "SeasonalAverage" => .seasonalAverage,
    "ExponentialSmoothing" => .exponentialSmoothing,
    "Arimax" => .arimax,
    "TCNForecaster" => .tCNForecaster,
    "ElasticNet" => .elasticNet,
    "GradientBoosting" => .gradientBoosting,
    "DecisionTree" => .decisionTree,
    "KNN" => .kNN,
    "LassoLars" => .lassoLars,
    "SGD" => .sGD,
    "RandomForest" => .randomForest,
    "ExtremeRandomTrees" => .extremeRandomTrees,
    "LightGBM" => .lightGBM,
    "XGBoostRegressor" => .xGBoostRegressor,
    _ => throw ArgumentError('Unknown ForecastingModels value: $value'),
  };
}
