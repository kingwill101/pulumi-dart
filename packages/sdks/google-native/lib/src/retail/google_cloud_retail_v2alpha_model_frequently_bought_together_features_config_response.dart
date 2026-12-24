// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional configs for the frequently-bought-together model type.
class const GoogleCloudRetailV2alphaModelFrequentlyBoughtTogetherFeaturesConfigResponse({
  /// Optional. Specifies the context of the model when it is used in predict requests. Can only be set for the `frequently-bought-together` type. If it isn't specified, it defaults to MULTIPLE_CONTEXT_PRODUCTS.
  required final pulumi.Input<String> contextProductsType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'contextProductsType': contextProductsType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contextProductsType: pulumi.decodeInput(
        map['contextProductsType'],
        pulumi.decodeString,
      ),
    );
  }
}
