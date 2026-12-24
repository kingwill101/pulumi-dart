// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_retail_v2beta_model_frequently_bought_together_features_config_context_products_type.dart';

/// Additional configs for the frequently-bought-together model type.
class const GoogleCloudRetailV2betaModelFrequentlyBoughtTogetherFeaturesConfig({
  /// Optional. Specifies the context of the model when it is used in predict requests. Can only be set for the `frequently-bought-together` type. If it isn't specified, it defaults to MULTIPLE_CONTEXT_PRODUCTS.
  final pulumi.Input<
    GoogleCloudRetailV2betaModelFrequentlyBoughtTogetherFeaturesConfigContextProductsType?
  >?
  contextProductsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contextProductsType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudRetailV2betaModelFrequentlyBoughtTogetherFeaturesConfigContextProductsType,
            String
          >(contextProductsType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contextProductsType: pulumi.decodeEnumOptionalInput(
        map['contextProductsType'],
        GoogleCloudRetailV2betaModelFrequentlyBoughtTogetherFeaturesConfigContextProductsType
            .fromValue,
      ),
    );
  }
}
