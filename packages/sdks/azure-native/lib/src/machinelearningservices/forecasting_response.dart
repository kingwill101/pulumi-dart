import 'package:pulumi/pulumi.dart' as pulumi;

import 'auto_ncross_validations_response.dart';
import 'custom_ncross_validations_response.dart';
import 'forecasting_settings_response.dart';
import 'forecasting_training_settings_response.dart';
import 'mltable_job_input_response.dart';
import 'table_vertical_featurization_settings_response.dart';
import 'table_vertical_limit_settings_response.dart';

/// Forecasting task in AutoML Table vertical.
class ForecastingResponse {
  /// Columns to use for CVSplit data.
  final pulumi.Input<List<String>?>? cvSplitColumnNames;

  /// Featurization inputs needed for AutoML job.
  final pulumi.Input<TableVerticalFeaturizationSettingsResponse?>?
  featurizationSettings;

  /// Forecasting task specific inputs.
  final pulumi.Input<ForecastingSettingsResponse?>? forecastingSettings;

  /// Execution constraints for AutoMLJob.
  final pulumi.Input<TableVerticalLimitSettingsResponse?>? limitSettings;

  /// Enum for setting log verbosity.
  final pulumi.Input<String?>? logVerbosity;

  /// Number of cross validation folds to be applied on training dataset
  /// when validation dataset is not provided.
  final pulumi.Input<dynamic>? nCrossValidations;

  /// Primary metrics for Forecasting task.
  final pulumi.Input<String?>? primaryMetric;

  /// Target column name: This is prediction values column.
  /// Also known as label column name in context of classification tasks.
  final pulumi.Input<String?>? targetColumnName;

  /// AutoMLJob Task type.
  /// Expected value is 'Forecasting'.
  final pulumi.Input<String> taskType;

  /// Test data input.
  final pulumi.Input<MLTableJobInputResponse?>? testData;

  /// The fraction of test dataset that needs to be set aside for validation purpose.
  /// Values between (0.0 , 1.0)
  /// Applied when validation dataset is not provided.
  final pulumi.Input<double?>? testDataSize;

  /// [Required] Training data input.
  final pulumi.Input<MLTableJobInputResponse> trainingData;

  /// Inputs for training phase for an AutoML Job.
  final pulumi.Input<ForecastingTrainingSettingsResponse?>? trainingSettings;

  /// Validation data inputs.
  final pulumi.Input<MLTableJobInputResponse?>? validationData;

  /// The fraction of training dataset that needs to be set aside for validation purpose.
  /// Values between (0.0 , 1.0)
  /// Applied when validation dataset is not provided.
  final pulumi.Input<double?>? validationDataSize;

  /// The name of the sample weight column. Automated ML supports a weighted column as an input, causing rows in the data to be weighted up or down.
  final pulumi.Input<String?>? weightColumnName;

  /// Creates a new [ForecastingResponse].
  /// [cvSplitColumnNames] Columns to use for CVSplit data.
  /// [featurizationSettings] Featurization inputs needed for AutoML job.
  /// [forecastingSettings] Forecasting task specific inputs.
  /// [limitSettings] Execution constraints for AutoMLJob.
  /// [logVerbosity] Enum for setting log verbosity.
  /// [nCrossValidations] Number of cross validation folds to be applied on training dataset
  /// [primaryMetric] Primary metrics for Forecasting task.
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
    this.forecastingSettings,
    this.limitSettings,
    pulumi.Input<String?>? logVerbosity,
    this.nCrossValidations,
    pulumi.Input<String?>? primaryMetric,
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
       primaryMetric =
           primaryMetric ??
           pulumi.Input.fromValue('NormalizedRootMeanSquaredError');

  /// Typed view of [nCrossValidations].
  pulumi.Output<ForecastingResponseNCrossValidationsUnion?>?
  get nCrossValidationsValue => switch (nCrossValidations) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ForecastingResponseNCrossValidationsUnion?>(
        input,
        (value) => value == null
            ? null
            : ForecastingResponseNCrossValidationsUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cvSplitColumnNames': ?cvSplitColumnNames,
      'featurizationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            TableVerticalFeaturizationSettingsResponse,
            Map<String, dynamic>
          >(featurizationSettings, (value) => value.toMap()),
      'forecastingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ForecastingSettingsResponse,
            Map<String, dynamic>
          >(forecastingSettings, (value) => value.toMap()),
      'limitSettings':
          ?pulumi.Input.mapOptionalInputValue<
            TableVerticalLimitSettingsResponse,
            Map<String, dynamic>
          >(limitSettings, (value) => value.toMap()),
      'logVerbosity': ?logVerbosity,
      'nCrossValidations': ?nCrossValidations,
      'primaryMetric': ?primaryMetric,
      'targetColumnName': ?targetColumnName,
      'taskType': taskType,
      'testData':
          ?pulumi.Input.mapOptionalInputValue<
            MLTableJobInputResponse,
            Map<String, dynamic>
          >(testData, (value) => value.toMap()),
      'testDataSize': ?testDataSize,
      'trainingData':
          pulumi.Input.mapInputValue<
            MLTableJobInputResponse,
            Map<String, dynamic>
          >(trainingData, (value) => value.toMap()),
      'trainingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ForecastingTrainingSettingsResponse,
            Map<String, dynamic>
          >(trainingSettings, (value) => value.toMap()),
      'validationData':
          ?pulumi.Input.mapOptionalInputValue<
            MLTableJobInputResponse,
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
        TableVerticalFeaturizationSettingsResponse.fromMap,
      ),
      forecastingSettings: pulumi.decodeOptionalObjectInput(
        map['forecastingSettings'],
        ForecastingSettingsResponse.fromMap,
      ),
      limitSettings: pulumi.decodeOptionalObjectInput(
        map['limitSettings'],
        TableVerticalLimitSettingsResponse.fromMap,
      ),
      logVerbosity: pulumi.decodeOptionalInput(
        map['logVerbosity'],
        pulumi.decodeString,
      ),
      nCrossValidations: pulumi.decodeOptionalInput(
        map['nCrossValidations'],
        (value) => value,
      ),
      primaryMetric: pulumi.decodeOptionalInput(
        map['primaryMetric'],
        pulumi.decodeString,
      ),
      targetColumnName: pulumi.decodeOptionalInput(
        map['targetColumnName'],
        pulumi.decodeString,
      ),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
      testData: pulumi.decodeOptionalObjectInput(
        map['testData'],
        MLTableJobInputResponse.fromMap,
      ),
      testDataSize: pulumi.decodeOptionalInput(
        map['testDataSize'],
        pulumi.decodeNumber,
      ),
      trainingData: pulumi.decodeObjectInput(
        map['trainingData'],
        MLTableJobInputResponse.fromMap,
      ),
      trainingSettings: pulumi.decodeOptionalObjectInput(
        map['trainingSettings'],
        ForecastingTrainingSettingsResponse.fromMap,
      ),
      validationData: pulumi.decodeOptionalObjectInput(
        map['validationData'],
        MLTableJobInputResponse.fromMap,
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
sealed class ForecastingResponseNCrossValidationsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ForecastingResponseNCrossValidationsUnion item => item,
    AutoNCrossValidationsResponse item =>
      ForecastingResponseNCrossValidationsUnionAsAutoNCrossValidationsResponse(
        item,
      ),
    CustomNCrossValidationsResponse item =>
      ForecastingResponseNCrossValidationsUnionAsCustomNCrossValidationsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ForecastingResponseNCrossValidationsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ForecastingResponseNCrossValidationsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['mode']) {
    'Auto' =>
      ForecastingResponseNCrossValidationsUnionAsAutoNCrossValidationsResponse(
        AutoNCrossValidationsResponse.fromMap(map),
      ),
    'Custom' =>
      ForecastingResponseNCrossValidationsUnionAsCustomNCrossValidationsResponse(
        CustomNCrossValidationsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ForecastingResponseNCrossValidationsUnion discriminator',
    ),
  };
}

final class const ForecastingResponseNCrossValidationsUnionAsAutoNCrossValidationsResponse(
  final AutoNCrossValidationsResponse value,
) extends ForecastingResponseNCrossValidationsUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Auto', ...value.toMap()};
}

final class const ForecastingResponseNCrossValidationsUnionAsCustomNCrossValidationsResponse(
  final CustomNCrossValidationsResponse value,
) extends ForecastingResponseNCrossValidationsUnion {
  @override
  Map<String, dynamic> toMap() => {'mode': 'Custom', ...value.toMap()};
}
