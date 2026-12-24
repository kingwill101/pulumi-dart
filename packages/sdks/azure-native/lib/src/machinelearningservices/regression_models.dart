import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum for all Regression models supported by AutoML.
enum RegressionModels(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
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

  static RegressionModels fromValue(String value) => switch (value) {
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
    _ => throw ArgumentError('Unknown RegressionModels value: $value'),
  };
}
