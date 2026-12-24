import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_ncross_validations.dart';
import 'classification_training_settings.dart';
import 'custom_ncross_validations.dart';
import 'mltable_job_input.dart';
import 'table_vertical_featurization_settings.dart';
import 'table_vertical_limit_settings.dart';

/// Classification task in AutoML Table vertical.
class Classification {
  /// Columns to use for CVSplit data.
  final pulumi.Input<List<String>?>? cvSplitColumnNames;

  /// Featurization inputs needed for AutoML job.
  final pulumi.Input<TableVerticalFeaturizationSettings?>?
  featurizationSettings;

  /// Execution constraints for AutoMLJob.
  final pulumi.Input<TableVerticalLimitSettings?>? limitSettings;

  /// Enum for setting log verbosity.
  final pulumi.Input<dynamic>? logVerbosity;

  /// Number of cross validation folds to be applied on training dataset
  /// when validation dataset is not provided.
  final pulumi.Input<dynamic>? nCrossValidations;

  /// Positive label for binary metrics calculation.
  final pulumi.Input<String?>? positiveLabel;

  /// Primary metrics for classification tasks.
  final pulumi.Input<dynamic>? primaryMetric;

  /// Target column name: This is prediction values column.
  /// Also known as label column name in context of classification tasks.
  final pulumi.Input<String?>? targetColumnName;

  /// AutoMLJob Task type.
  /// Expected value is 'Classification'.
  final pulumi.Input<String> taskType;

  /// Test data input.
  final pulumi.Input<MLTableJobInput?>? testData;

  /// The fraction of test dataset that needs to be set aside for validation purpose.
  /// Values between (0.0 , 1.0)
  /// Applied when validation dataset is not provided.
  final pulumi.Input<double?>? testDataSize;

  /// [Required] Training data input.
  final pulumi.Input<MLTableJobInput> trainingData;

  /// Inputs for training phase for an AutoML Job.
  final pulumi.Input<ClassificationTrainingSettings?>? trainingSettings;

  /// Validation data inputs.
  final pulumi.Input<MLTableJobInput?>? validationData;

  /// The fraction of training dataset that needs to be set aside for validation purpose.
  /// Values between (0.0 , 1.0)
  /// Applied when validation dataset is not provided.
  final pulumi.Input<double?>? validationDataSize;

  /// The name of the sample weight column. Automated ML supports a weighted column as an input, causing rows in the data to be weighted up or down.
  final pulumi.Input<String?>? weightColumnName;

  /// Creates a new [Classification].
  /// [cvSplitColumnNames] Columns to use for CVSplit data.
  /// [featurizationSettings] Featurization inputs needed for AutoML job.
  /// [limitSettings] Execution constraints for AutoMLJob.
  /// [logVerbosity] Enum for setting log verbosity.
  /// [nCrossValidations] Number of cross validation folds to be applied on training dataset
  /// [positiveLabel] Positive label for binary metrics calculation.
  /// [primaryMetric] Primary metrics for classification tasks.
  /// [targetColumnName] Target column name: This is prediction values column.
  /// [taskType] AutoMLJob Task type.
  /// [testData] Test data input.
  /// [testDataSize] The fraction of test dataset that needs to be set aside for validation purpose.
  /// [trainingData] [Required] Training data input.
  /// [trainingSettings] Inputs for training phase for an AutoML Job.
  /// [validationData] Validation data inputs.
  /// [validationDataSize] The fraction of training dataset that needs to be set aside for validation purpose.
  /// [weightColumnName] The name of the sample weight column. Automated ML supports a weighted column as an input, causing rows in the data to be weighted up or down.
  new({
    this.cvSplitColumnNames,
    this.featurizationSettings,
    this.limitSettings,
    pulumi.Input<dynamic>? logVerbosity,
    this.nCrossValidations,
    this.positiveLabel,
    pulumi.Input<dynamic>? primaryMetric,
    this.targetColumnName,
    required this.taskType,
    this.testData,
    this.testDataSize,
    required this.trainingData,
    this.trainingSettings,
    this.validationData,
    this.validationDataSize,
    this.weightColumnName,
  }) : logVerbosity = logVerbosity ?? pulumi.Input.fromValue('Info'),
       primaryMetric = primaryMetric ?? pulumi.Input.fromValue('AUCWeighted');

  /// Typed view of [nCrossValidations].
  pulumi.Output<ClassificationNCrossValidationsUnion?>?
  get nCrossValidationsValue => switch (nCrossValidations) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ClassificationNCrossValidationsUnion?>(
        input,
        (value) => value == null
            ? null
            : ClassificationNCrossValidationsUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cvSplitColumnNames': ?cvSplitColumnNames,
      'featurizationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            TableVerticalFeaturizationSettings,
            Map<String, dynamic>
          >(featurizationSettings, (value) => value.toMap()),
      'limitSettings':
          ?pulumi.Input.mapOptionalInputValue<
            TableVerticalLimitSettings,
            Map<String, dynamic>
          >(limitSettings, (value) => value.toMap()),
      'logVerbosity': ?logVerbosity,
      'nCrossValidations': ?nCrossValidations,
      'positiveLabel': ?positiveLabel,
      'primaryMetric': ?primaryMetric,
      'targetColumnName': ?targetColumnName,
      'taskType': taskType,
      'testData':
          ?pulumi.Input.mapOptionalInputValue<
            MLTableJobInput,
            Map<String, dynamic>
          >(testData, (value) => value.toMap()),
      'testDataSize': ?testDataSize,
      'trainingData':
          pulumi.Input.mapInputValue<MLTableJobInput, Map<String, dynamic>>(
            trainingData,
            (value) => value.toMap(),
          ),
      'trainingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ClassificationTrainingSettings,
            Map<String, dynamic>
          >(trainingSettings, (value) => value.toMap()),
      'validationData':
          ?pulumi.Input.mapOptionalInputValue<
            MLTableJobInput,
            Map<String, dynamic>
          >(validationData, (value) => value.toMap()),
      'validationDataSize': ?validationDataSize,
      'weightColumnName': ?weightColumnName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cvSplitColumnNames: pulumi.decodeOptionalInput(
        map['cvSplitColumnNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      featurizationSettings: pulumi.decodeOptionalObjectInput(
        map['featurizationSettings'],
        TableVerticalFeaturizationSettings.fromMap,
      ),
      limitSettings: pulumi.decodeOptionalObjectInput(
        map['limitSettings'],
        TableVerticalLimitSettings.fromMap,
      ),
      logVerbosity: pulumi.decodeOptionalInput(
        map['logVerbosity'],
        (value) => value,
      ),
      nCrossValidations: pulumi.decodeOptionalInput(
        map['nCrossValidations'],
        (value) => value,
      ),
      positiveLabel: pulumi.decodeOptionalInput(
        map['positiveLabel'],
        pulumi.decodeString,
      ),
      primaryMetric: pulumi.decodeOptionalInput(
        map['primaryMetric'],
        (value) => value,
      ),
      targetColumnName: pulumi.decodeOptionalInput(
        map['targetColumnName'],
        pulumi.decodeString,
      ),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
      testData: pulumi.decodeOptionalObjectInput(
        map['testData'],
        MLTableJobInput.fromMap,
      ),
      testDataSize: pulumi.decodeOptionalInput(
        map['testDataSize'],
        pulumi.decodeNumber,
      ),
      trainingData: pulumi.decodeObjectInput(
        map['trainingData'],
        MLTableJobInput.fromMap,
      ),
      trainingSettings: pulumi.decodeOptionalObjectInput(
        map['trainingSettings'],
        ClassificationTrainingSettings.fromMap,
      ),
      validationData: pulumi.decodeOptionalObjectInput(
        map['validationData'],
        MLTableJobInput.fromMap,
      ),
      validationDataSize: pulumi.decodeOptionalInput(
        map['validationDataSize'],
        pulumi.decodeNumber,
      ),
      weightColumnName: pulumi.decodeOptionalInput(
        map['weightColumnName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'mode' wire property.
sealed class ClassificationNCrossValidationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ClassificationNCrossValidationsUnion item => item,
    AutoNCrossValidations item =>
      ClassificationNCrossValidationsUnionAsAutoNCrossValidations(item),
    CustomNCrossValidations item =>
      ClassificationNCrossValidationsUnionAsCustomNCrossValidations(item),
    Map map => pulumi.decodeObject(
      map,
      ClassificationNCrossValidationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ClassificationNCrossValidationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['mode']) {
    'Auto' => ClassificationNCrossValidationsUnionAsAutoNCrossValidations(
      AutoNCrossValidations.fromMap(map),
    ),
    'Custom' => ClassificationNCrossValidationsUnionAsCustomNCrossValidations(
      CustomNCrossValidations.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ClassificationNCrossValidationsUnion discriminator',
    ),
  };
}

final class const ClassificationNCrossValidationsUnionAsAutoNCrossValidations(
  final AutoNCrossValidations value,
) extends ClassificationNCrossValidationsUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Auto', ...value.toMap()};
}

final class const ClassificationNCrossValidationsUnionAsCustomNCrossValidations(
  final CustomNCrossValidations value,
) extends ClassificationNCrossValidationsUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Custom', ...value.toMap()};
}
