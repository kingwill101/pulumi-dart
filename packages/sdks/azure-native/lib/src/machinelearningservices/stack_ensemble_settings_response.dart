// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Advances setting to customize StackEnsemble run.
class StackEnsembleSettingsResponse {
  /// Optional parameters to pass to the initializer of the meta-learner.
  final pulumi.Input<dynamic>? stackMetaLearnerKWargs;

  /// Specifies the proportion of the training set (when choosing train and validation type of training) to be reserved for training the meta-learner. Default value is 0.2.
  final pulumi.Input<double?>? stackMetaLearnerTrainPercentage;

  /// The meta-learner is a model trained on the output of the individual heterogeneous models.\r\nDefault meta-learners are LogisticRegression for classification tasks (or LogisticRegressionCV if cross-validation is enabled) and ElasticNet for regression/forecasting tasks (or ElasticNetCV if cross-validation is enabled).\r\nThis parameter can be one of the following strings: LogisticRegression, LogisticRegressionCV, LightGBMClassifier, ElasticNet, ElasticNetCV, LightGBMRegressor, or LinearRegression
  final pulumi.Input<String?>? stackMetaLearnerType;

  /// Creates a new [StackEnsembleSettingsResponse].
  /// [stackMetaLearnerKWargs] Optional parameters to pass to the initializer of the meta-learner.
  /// [stackMetaLearnerTrainPercentage] Specifies the proportion of the training set (when choosing train and validation type of training) to be reserved for training the meta-learner. Default value is 0.2.
  /// [stackMetaLearnerType] The meta-learner is a model trained on the output of the individual heterogeneous models.\r\nDefault meta-learners are LogisticRegression for classification tasks (or LogisticRegressionCV if cross-validation is enabled) and ElasticNet for regression/forecasting tasks (or ElasticNetCV if cross-validation is enabled).\r\nThis parameter can be one of the following strings: LogisticRegression, LogisticRegressionCV, LightGBMClassifier, ElasticNet, ElasticNetCV, LightGBMRegressor, or LinearRegression
  new({
    this.stackMetaLearnerKWargs,
    pulumi.Input<double?>? stackMetaLearnerTrainPercentage,
    pulumi.Input<String?>? stackMetaLearnerType,
  }) : stackMetaLearnerTrainPercentage =
           stackMetaLearnerTrainPercentage ?? pulumi.Input.fromValue(0.2),
       stackMetaLearnerType =
           stackMetaLearnerType ?? pulumi.Input.fromValue('None');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stackMetaLearnerKWargs': ?stackMetaLearnerKWargs,
      'stackMetaLearnerTrainPercentage': ?stackMetaLearnerTrainPercentage,
      'stackMetaLearnerType': ?stackMetaLearnerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stackMetaLearnerKWargs: pulumi.decodeOptionalInput(
        map['stackMetaLearnerKWargs'],
        (value) => value,
      ),
      stackMetaLearnerTrainPercentage: pulumi.decodeOptionalInput(
        map['stackMetaLearnerTrainPercentage'],
        pulumi.decodeNumber,
      ),
      stackMetaLearnerType: pulumi.decodeOptionalInput(
        map['stackMetaLearnerType'],
        pulumi.decodeString,
      ),
    );
  }
}
