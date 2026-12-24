// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2alpha_model_frequently_bought_together_features_config.dart';

/// Additional model features config.
class const GoogleCloudRetailV2alphaModelModelFeaturesConfig({
  /// Additional configs for frequently-bought-together models.
  final pulumi.Input<
    GoogleCloudRetailV2alphaModelFrequentlyBoughtTogetherFeaturesConfig?
  >?
  frequentlyBoughtTogetherConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequentlyBoughtTogetherConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2alphaModelFrequentlyBoughtTogetherFeaturesConfig,
            Map<String, dynamic>
          >(frequentlyBoughtTogetherConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequentlyBoughtTogetherConfig: pulumi.decodeOptionalObjectInput(
        map['frequentlyBoughtTogetherConfig'],
        GoogleCloudRetailV2alphaModelFrequentlyBoughtTogetherFeaturesConfig
            .fromMap,
      ),
    );
  }
}
