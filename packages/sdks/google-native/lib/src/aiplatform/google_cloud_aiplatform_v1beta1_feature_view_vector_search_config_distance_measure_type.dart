import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The distance measure used in nearest neighbor search.
enum GoogleCloudAiplatformV1beta1FeatureViewVectorSearchConfigDistanceMeasureType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  distanceMeasureTypeUnspecified("DISTANCE_MEASURE_TYPE_UNSPECIFIED"),
  squaredL2Distance("SQUARED_L2_DISTANCE"),
  cosineDistance("COSINE_DISTANCE"),
  dotProductDistance("DOT_PRODUCT_DISTANCE");

  static GoogleCloudAiplatformV1beta1FeatureViewVectorSearchConfigDistanceMeasureType
  fromValue(String value) => switch (value) {
    "DISTANCE_MEASURE_TYPE_UNSPECIFIED" => .distanceMeasureTypeUnspecified,
    "SQUARED_L2_DISTANCE" => .squaredL2Distance,
    "COSINE_DISTANCE" => .cosineDistance,
    "DOT_PRODUCT_DISTANCE" => .dotProductDistance,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAiplatformV1beta1FeatureViewVectorSearchConfigDistanceMeasureType value: $value',
    ),
  };
}
