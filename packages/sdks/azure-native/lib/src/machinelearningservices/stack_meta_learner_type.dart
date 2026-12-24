import 'package:pulumi/pulumi.dart' as pulumi;

/// The meta-learner is a model trained on the output of the individual heterogeneous models.\r\nDefault meta-learners are LogisticRegression for classification tasks (or LogisticRegressionCV if cross-validation is enabled) and ElasticNet for regression/forecasting tasks (or ElasticNetCV if cross-validation is enabled).\r\nThis parameter can be one of the following strings: LogisticRegression, LogisticRegressionCV, LightGBMClassifier, ElasticNet, ElasticNetCV, LightGBMRegressor, or LinearRegression
enum StackMetaLearnerType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  logisticRegression("LogisticRegression"),
  logisticRegressionCV("LogisticRegressionCV"),
  lightGBMClassifier("LightGBMClassifier"),
  elasticNet("ElasticNet"),
  elasticNetCV("ElasticNetCV"),
  lightGBMRegressor("LightGBMRegressor"),
  linearRegression("LinearRegression");

  static StackMetaLearnerType fromValue(String value) => switch (value) {
    "None" => .none,
    "LogisticRegression" => .logisticRegression,
    "LogisticRegressionCV" => .logisticRegressionCV,
    "LightGBMClassifier" => .lightGBMClassifier,
    "ElasticNet" => .elasticNet,
    "ElasticNetCV" => .elasticNetCV,
    "LightGBMRegressor" => .lightGBMRegressor,
    "LinearRegression" => .linearRegression,
    _ => throw ArgumentError('Unknown StackMetaLearnerType value: $value'),
  };
}
