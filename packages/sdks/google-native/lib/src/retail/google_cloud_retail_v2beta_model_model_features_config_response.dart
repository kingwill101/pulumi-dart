// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2beta_model_frequently_bought_together_features_config_response.dart';

/// Additional model features config.
class const GoogleCloudRetailV2betaModelModelFeaturesConfigResponse({
  /// Additional configs for frequently-bought-together models.
  required final pulumi.Input<
    GoogleCloudRetailV2betaModelFrequentlyBoughtTogetherFeaturesConfigResponse
  >
  frequentlyBoughtTogetherConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequentlyBoughtTogetherConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudRetailV2betaModelFrequentlyBoughtTogetherFeaturesConfigResponse,
            Map<String, dynamic>
          >(frequentlyBoughtTogetherConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequentlyBoughtTogetherConfig: pulumi.decodeObjectInput(
        map['frequentlyBoughtTogetherConfig'],
        GoogleCloudRetailV2betaModelFrequentlyBoughtTogetherFeaturesConfigResponse
            .fromMap,
      ),
    );
  }
}
