// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_training_pipeline_input_data_config_bigquery_destination.dart';
import 'ai_training_pipeline_input_data_config_filter_split.dart';
import 'ai_training_pipeline_input_data_config_fraction_split.dart';
import 'ai_training_pipeline_input_data_config_gcs_destination.dart';
import 'ai_training_pipeline_input_data_config_predefined_split.dart';
import 'ai_training_pipeline_input_data_config_stratified_split.dart';
import 'ai_training_pipeline_input_data_config_timestamp_split.dart';

class const AiTrainingPipelineInputDataConfig({
  /// Applicable only to custom training with Datasets that have DataItems and Annotations. Cloud Storage URI that points to a YAML file describing the annotation schema.
  final pulumi.Input<String?>? annotationSchemaUri,

  /// Applicable only to Datasets that have DataItems and Annotations. A filter on Annotations of the Dataset.
  final pulumi.Input<String?>? annotationsFilter,

  /// The BigQuery location where the training data is to be written to.
  /// Structure is documented below.
  final pulumi.Input<AiTrainingPipelineInputDataConfigBigqueryDestination?>?
  bigqueryDestination,

  /// The ID of the Dataset in the same Project and Location which data will be used to train the Model.
  required final pulumi.Input<String> datasetId,

  /// Assigns input data to training, validation, and test sets based on the given filters.
  /// Structure is documented below.
  final pulumi.Input<AiTrainingPipelineInputDataConfigFilterSplit?>?
  filterSplit,

  /// The instructions how the input data should be split between the training, validation and test sets.
  /// Structure is documented below.
  final pulumi.Input<AiTrainingPipelineInputDataConfigFractionSplit?>?
  fractionSplit,

  /// The Cloud Storage location where the training data is to be written to.
  /// Structure is documented below.
  final pulumi.Input<AiTrainingPipelineInputDataConfigGcsDestination?>?
  gcsDestination,

  /// Whether to persist the ML use assignment to data item system labels.
  final pulumi.Input<bool?>? persistMlUseAssignment,

  /// Assigns input data to training, validation, and test sets based on the value of a provided key. Supported only for tabular Datasets.
  /// Structure is documented below.
  final pulumi.Input<AiTrainingPipelineInputDataConfigPredefinedSplit?>?
  predefinedSplit,

  /// Only applicable to Datasets that have SavedQueries. The ID of a SavedQuery under the Dataset specified by datasetId used for filtering Annotations for training.
  final pulumi.Input<String?>? savedQueryId,

  /// Assigns input data to the training, validation, and test sets so that the distribution of values found in the categorical column is mirrored within each split. Supported only for tabular Datasets.
  /// Structure is documented below.
  final pulumi.Input<AiTrainingPipelineInputDataConfigStratifiedSplit?>?
  stratifiedSplit,

  /// Assigns input data to training, validation, and test sets based on provided timestamps. Supported only for tabular Datasets.
  /// Structure is documented below.
  final pulumi.Input<AiTrainingPipelineInputDataConfigTimestampSplit?>?
  timestampSplit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotationSchemaUri': ?annotationSchemaUri,
      'annotationsFilter': ?annotationsFilter,
      'bigqueryDestination':
          ?pulumi.Input.mapOptionalInputValue<
            AiTrainingPipelineInputDataConfigBigqueryDestination,
            Map<String, dynamic>
          >(bigqueryDestination, (value) => value.toMap()),
      'datasetId': datasetId,
      'filterSplit':
          ?pulumi.Input.mapOptionalInputValue<
            AiTrainingPipelineInputDataConfigFilterSplit,
            Map<String, dynamic>
          >(filterSplit, (value) => value.toMap()),
      'fractionSplit':
          ?pulumi.Input.mapOptionalInputValue<
            AiTrainingPipelineInputDataConfigFractionSplit,
            Map<String, dynamic>
          >(fractionSplit, (value) => value.toMap()),
      'gcsDestination':
          ?pulumi.Input.mapOptionalInputValue<
            AiTrainingPipelineInputDataConfigGcsDestination,
            Map<String, dynamic>
          >(gcsDestination, (value) => value.toMap()),
      'persistMlUseAssignment': ?persistMlUseAssignment,
      'predefinedSplit':
          ?pulumi.Input.mapOptionalInputValue<
            AiTrainingPipelineInputDataConfigPredefinedSplit,
            Map<String, dynamic>
          >(predefinedSplit, (value) => value.toMap()),
      'savedQueryId': ?savedQueryId,
      'stratifiedSplit':
          ?pulumi.Input.mapOptionalInputValue<
            AiTrainingPipelineInputDataConfigStratifiedSplit,
            Map<String, dynamic>
          >(stratifiedSplit, (value) => value.toMap()),
      'timestampSplit':
          ?pulumi.Input.mapOptionalInputValue<
            AiTrainingPipelineInputDataConfigTimestampSplit,
            Map<String, dynamic>
          >(timestampSplit, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotationSchemaUri: pulumi.decodeOptionalInput(
        map['annotationSchemaUri'],
        pulumi.decodeString,
      ),
      annotationsFilter: pulumi.decodeOptionalInput(
        map['annotationsFilter'],
        pulumi.decodeString,
      ),
      bigqueryDestination: pulumi.decodeOptionalObjectInput(
        map['bigqueryDestination'],
        AiTrainingPipelineInputDataConfigBigqueryDestination.fromMap,
      ),
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      filterSplit: pulumi.decodeOptionalObjectInput(
        map['filterSplit'],
        AiTrainingPipelineInputDataConfigFilterSplit.fromMap,
      ),
      fractionSplit: pulumi.decodeOptionalObjectInput(
        map['fractionSplit'],
        AiTrainingPipelineInputDataConfigFractionSplit.fromMap,
      ),
      gcsDestination: pulumi.decodeOptionalObjectInput(
        map['gcsDestination'],
        AiTrainingPipelineInputDataConfigGcsDestination.fromMap,
      ),
      persistMlUseAssignment: pulumi.decodeOptionalInput(
        map['persistMlUseAssignment'],
        pulumi.decodeBool,
      ),
      predefinedSplit: pulumi.decodeOptionalObjectInput(
        map['predefinedSplit'],
        AiTrainingPipelineInputDataConfigPredefinedSplit.fromMap,
      ),
      savedQueryId: pulumi.decodeOptionalInput(
        map['savedQueryId'],
        pulumi.decodeString,
      ),
      stratifiedSplit: pulumi.decodeOptionalObjectInput(
        map['stratifiedSplit'],
        AiTrainingPipelineInputDataConfigStratifiedSplit.fromMap,
      ),
      timestampSplit: pulumi.decodeOptionalObjectInput(
        map['timestampSplit'],
        AiTrainingPipelineInputDataConfigTimestampSplit.fromMap,
      ),
    );
  }
}
