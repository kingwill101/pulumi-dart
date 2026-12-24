// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2alpha_model_model_features_config.dart';
import 'google_cloud_retail_v2alpha_model_page_optimization_config.dart';
import 'model_filtering_option_retail_v2alpha.dart';
import 'model_periodic_tuning_state_retail_v2alpha.dart';
import 'model_training_state_retail_v2alpha.dart';

/// {@template pulumi_retail_v2alpha_model_retail_v2alpha_args_doc}
/// The set of arguments for Model.
/// {@endtemplate}
/// {@macro pulumi_retail_v2alpha_model_retail_v2alpha_args_doc}
class const ModelRetailV2alphaArgs({
  required final pulumi.Input<String> catalogId,

  /// The display name of the model. Should be human readable, used to display Recommendation Models in the Retail Cloud Console Dashboard. UTF-8 encoded string with limit of 1024 characters.
  required final pulumi.Input<String> displayName,

  /// Optional. Whether to run a dry run to validate the request (without actually creating the model).
  final pulumi.Input<bool?>? dryRun,

  /// Optional. If `RECOMMENDATIONS_FILTERING_ENABLED`, recommendation filtering by attributes is enabled for the model.
  final pulumi.Input<ModelFilteringOptionRetailV2alpha?>? filteringOption,
  final pulumi.Input<String?>? location,

  /// Optional. Additional model features config.
  final pulumi.Input<GoogleCloudRetailV2alphaModelModelFeaturesConfig?>?
  modelFeaturesConfig,

  /// The fully qualified resource name of the model. Format: `projects/{project_number}/locations/{location_id}/catalogs/{catalog_id}/models/{model_id}` catalog_id has char limit of 50. recommendation_model_id has char limit of 40.
  final pulumi.Input<String?>? name,

  /// Optional. The optimization objective e.g. `cvr`. Currently supported values: `ctr`, `cvr`, `revenue-per-order`. If not specified, we choose default based on model type. Default depends on type of recommendation: `recommended-for-you` =&gt; `ctr` `others-you-may-like` =&gt; `ctr` `frequently-bought-together` =&gt; `revenue_per_order` This field together with optimization_objective describe model metadata to use to control model training and serving. See https://cloud.google.com/retail/docs/models for more details on what the model metadata control and which combination of parameters are valid. For invalid combinations of parameters (e.g. type = `frequently-bought-together` and optimization_objective = `ctr`), you receive an error 400 if you try to create/update a recommendation with this set of knobs.
  final pulumi.Input<String?>? optimizationObjective,

  /// Optional. The page optimization config.
  final pulumi.Input<GoogleCloudRetailV2alphaModelPageOptimizationConfig?>?
  pageOptimizationConfig,

  /// Optional. The state of periodic tuning. The period we use is 3 months - to do a one-off tune earlier use the `TuneModel` method. Default value is `PERIODIC_TUNING_ENABLED`.
  final pulumi.Input<ModelPeriodicTuningStateRetailV2alpha?>?
  periodicTuningState,
  final pulumi.Input<String?>? project,

  /// Optional. The training state that the model is in (e.g. `TRAINING` or `PAUSED`). Since part of the cost of running the service is frequency of training - this can be used to determine when to train model in order to control cost. If not specified: the default value for `CreateModel` method is `TRAINING`. The default value for `UpdateModel` method is to keep the state the same as before.
  final pulumi.Input<ModelTrainingStateRetailV2alpha?>? trainingState,

  /// The type of model e.g. `home-page`. Currently supported values: `recommended-for-you`, `others-you-may-like`, `frequently-bought-together`, `page-optimization`, `similar-items`, `buy-it-again`, `on-sale-items`, and `recently-viewed`(readonly value). This field together with optimization_objective describe model metadata to use to control model training and serving. See https://cloud.google.com/retail/docs/models for more details on what the model metadata control and which combination of parameters are valid. For invalid combinations of parameters (e.g. type = `frequently-bought-together` and optimization_objective = `ctr`), you receive an error 400 if you try to create/update a recommendation with this set of knobs.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': catalogId,
      'displayName': displayName,
      'dryRun': ?dryRun,
      'filteringOption':
          ?pulumi.Input.mapOptionalInputValue<
            ModelFilteringOptionRetailV2alpha,
            String
          >(filteringOption, (value) => value.wireValue),
      'location': ?location,
      'modelFeaturesConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaModelModelFeaturesConfig,
            Map<String, dynamic>
          >(modelFeaturesConfig, (value) => value.toMap()),
      'name': ?name,
      'optimizationObjective': ?optimizationObjective,
      'pageOptimizationConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaModelPageOptimizationConfig,
            Map<String, dynamic>
          >(pageOptimizationConfig, (value) => value.toMap()),
      'periodicTuningState':
          ?pulumi.Input.mapOptionalInputValue<
            ModelPeriodicTuningStateRetailV2alpha,
            String
          >(periodicTuningState, (value) => value.wireValue),
      'project': ?project,
      'trainingState':
          ?pulumi.Input.mapOptionalInputValue<
            ModelTrainingStateRetailV2alpha,
            String
          >(trainingState, (value) => value.wireValue),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeInput(map['catalogId'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      dryRun: pulumi.decodeOptionalInput(map['dryRun'], pulumi.decodeBool),
      filteringOption: pulumi.decodeEnumOptionalInput(
        map['filteringOption'],
        ModelFilteringOptionRetailV2alpha.fromValue,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      modelFeaturesConfig: pulumi.decodeOptionalObjectInput(
        map['modelFeaturesConfig'],
        GoogleCloudRetailV2alphaModelModelFeaturesConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      optimizationObjective: pulumi.decodeOptionalInput(
        map['optimizationObjective'],
        pulumi.decodeString,
      ),
      pageOptimizationConfig: pulumi.decodeOptionalObjectInput(
        map['pageOptimizationConfig'],
        GoogleCloudRetailV2alphaModelPageOptimizationConfig.fromMap,
      ),
      periodicTuningState: pulumi.decodeEnumOptionalInput(
        map['periodicTuningState'],
        ModelPeriodicTuningStateRetailV2alpha.fromValue,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      trainingState: pulumi.decodeEnumOptionalInput(
        map['trainingState'],
        ModelTrainingStateRetailV2alpha.fromValue,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
