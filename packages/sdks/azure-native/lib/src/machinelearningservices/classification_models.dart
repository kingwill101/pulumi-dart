import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum for all classification models supported by AutoML.
enum ClassificationModels(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  logisticRegression("LogisticRegression"),
  sGD("SGD"),
  multinomialNaiveBayes("MultinomialNaiveBayes"),
  bernoulliNaiveBayes("BernoulliNaiveBayes"),
  sVM("SVM"),
  linearSVM("LinearSVM"),
  kNN("KNN"),
  decisionTree("DecisionTree"),
  randomForest("RandomForest"),
  extremeRandomTrees("ExtremeRandomTrees"),
  lightGBM("LightGBM"),
  gradientBoosting("GradientBoosting"),
  xGBoostClassifier("XGBoostClassifier");

  static ClassificationModels fromValue(String value) => switch (value) {
    "LogisticRegression" => .logisticRegression,
    "SGD" => .sGD,
    "MultinomialNaiveBayes" => .multinomialNaiveBayes,
    "BernoulliNaiveBayes" => .bernoulliNaiveBayes,
    "SVM" => .sVM,
    "LinearSVM" => .linearSVM,
    "KNN" => .kNN,
    "DecisionTree" => .decisionTree,
    "RandomForest" => .randomForest,
    "ExtremeRandomTrees" => .extremeRandomTrees,
    "LightGBM" => .lightGBM,
    "GradientBoosting" => .gradientBoosting,
    "XGBoostClassifier" => .xGBoostClassifier,
    _ => throw ArgumentError('Unknown ClassificationModels value: $value'),
  };
}
