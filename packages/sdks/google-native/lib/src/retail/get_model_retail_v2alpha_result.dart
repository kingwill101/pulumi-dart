// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2alpha_model_model_features_config_response.dart';
import 'google_cloud_retail_v2alpha_model_page_optimization_config_response.dart';
import 'google_cloud_retail_v2alpha_model_serving_config_list_response.dart';

/// Result data returned by getModel.
class const GetModelRetailV2alphaResult({
  /// Timestamp the Recommendation Model was created at.
  final String? createTime,

  /// The state of data requirements for this model: `DATA_OK` and `DATA_ERROR`. Recommendation model cannot be trained if the data is in `DATA_ERROR` state. Recommendation model can have `DATA_ERROR` state even if serving state is `ACTIVE`: models were trained successfully before, but cannot be refreshed because model no longer has sufficient data for training.
  final String? dataState,

  /// The display name of the model. Should be human readable, used to display Recommendation Models in the Retail Cloud Console Dashboard. UTF-8 encoded string with limit of 1024 characters.
  final String? displayName,

  /// Optional. If `RECOMMENDATIONS_FILTERING_ENABLED`, recommendation filtering by attributes is enabled for the model.
  final String? filteringOption,

  /// The timestamp when the latest successful tune finished.
  final String? lastTuneTime,

  /// Optional. Additional model features config.
  final GoogleCloudRetailV2alphaModelModelFeaturesConfigResponse?
  modelFeaturesConfig,

  /// The fully qualified resource name of the model. Format: `projects/{project_number}/locations/{location_id}/catalogs/{catalog_id}/models/{model_id}` catalog_id has char limit of 50. recommendation_model_id has char limit of 40.
  final String? name,

  /// Optional. The optimization objective e.g. `cvr`. Currently supported values: `ctr`, `cvr`, `revenue-per-order`. If not specified, we choose default based on model type. Default depends on type of recommendation: `recommended-for-you` =&gt; `ctr` `others-you-may-like` =&gt; `ctr` `frequently-bought-together` =&gt; `revenue_per_order` This field together with optimization_objective describe model metadata to use to control model training and serving. See https://cloud.google.com/retail/docs/models for more details on what the model metadata control and which combination of parameters are valid. For invalid combinations of parameters (e.g. type = `frequently-bought-together` and optimization_objective = `ctr`), you receive an error 400 if you try to create/update a recommendation with this set of knobs.
  final String? optimizationObjective,

  /// Optional. The page optimization config.
  final GoogleCloudRetailV2alphaModelPageOptimizationConfigResponse?
  pageOptimizationConfig,

  /// Optional. The state of periodic tuning. The period we use is 3 months - to do a one-off tune earlier use the `TuneModel` method. Default value is `PERIODIC_TUNING_ENABLED`.
  final String? periodicTuningState,

  /// The list of valid serving configs associated with the PageOptimizationConfig.
  final List<GoogleCloudRetailV2alphaModelServingConfigListResponse>?
  servingConfigLists,

  /// The serving state of the model: `ACTIVE`, `NOT_ACTIVE`.
  final String? servingState,

  /// Optional. The training state that the model is in (e.g. `TRAINING` or `PAUSED`). Since part of the cost of running the service is frequency of training - this can be used to determine when to train model in order to control cost. If not specified: the default value for `CreateModel` method is `TRAINING`. The default value for `UpdateModel` method is to keep the state the same as before.
  final String? trainingState,

  /// The tune operation associated with the model. Can be used to determine if there is an ongoing tune for this recommendation. Empty field implies no tune is goig on.
  final String? tuningOperation,

  /// The type of model e.g. `home-page`. Currently supported values: `recommended-for-you`, `others-you-may-like`, `frequently-bought-together`, `page-optimization`, `similar-items`, `buy-it-again`, `on-sale-items`, and `recently-viewed`(readonly value). This field together with optimization_objective describe model metadata to use to control model training and serving. See https://cloud.google.com/retail/docs/models for more details on what the model metadata control and which combination of parameters are valid. For invalid combinations of parameters (e.g. type = `frequently-bought-together` and optimization_objective = `ctr`), you receive an error 400 if you try to create/update a recommendation with this set of knobs.
  final String? type,

  /// Timestamp the Recommendation Model was last updated. E.g. if a Recommendation Model was paused - this would be the time the pause was initiated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'dataState': ?dataState,
      'displayName': ?displayName,
      'filteringOption': ?filteringOption,
      'lastTuneTime': ?lastTuneTime,
      'modelFeaturesConfig': ?modelFeaturesConfig?.toMap(),
      'name': ?name,
      'optimizationObjective': ?optimizationObjective,
      'pageOptimizationConfig': ?pageOptimizationConfig?.toMap(),
      'periodicTuningState': ?periodicTuningState,
      'servingConfigLists': ?switch (servingConfigLists) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudRetailV2alphaModelServingConfigListResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'servingState': ?servingState,
      'trainingState': ?trainingState,
      'tuningOperation': ?tuningOperation,
      'type': ?type,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      dataState: pulumi.decodeOptional(map['dataState'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      filteringOption: pulumi.decodeOptional(
        map['filteringOption'],
        pulumi.decodeString,
      ),
      lastTuneTime: pulumi.decodeOptional(
        map['lastTuneTime'],
        pulumi.decodeString,
      ),
      modelFeaturesConfig: pulumi.decodeNullableObject(
        map['modelFeaturesConfig'],
        GoogleCloudRetailV2alphaModelModelFeaturesConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      optimizationObjective: pulumi.decodeOptional(
        map['optimizationObjective'],
        pulumi.decodeString,
      ),
      pageOptimizationConfig: pulumi.decodeNullableObject(
        map['pageOptimizationConfig'],
        GoogleCloudRetailV2alphaModelPageOptimizationConfigResponse.fromMap,
      ),
      periodicTuningState: pulumi.decodeOptional(
        map['periodicTuningState'],
        pulumi.decodeString,
      ),
      servingConfigLists: pulumi.decodeOptional(
        map['servingConfigLists'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRetailV2alphaModelServingConfigListResponse.fromMap,
        ),
      ),
      servingState: pulumi.decodeOptional(
        map['servingState'],
        pulumi.decodeString,
      ),
      trainingState: pulumi.decodeOptional(
        map['trainingState'],
        pulumi.decodeString,
      ),
      tuningOperation: pulumi.decodeOptional(
        map['tuningOperation'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
