import 'package:pulumi/pulumi.dart' as pulumi;

/// How the parameter should be scaled. Leave unset for `CATEGORICAL` parameters.
enum GoogleCloudAiplatformV1beta1StudySpecParameterSpecScaleType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  scaleTypeUnspecified("SCALE_TYPE_UNSPECIFIED"),
  unitLinearScale("UNIT_LINEAR_SCALE"),
  unitLogScale("UNIT_LOG_SCALE"),
  unitReverseLogScale("UNIT_REVERSE_LOG_SCALE");

  static GoogleCloudAiplatformV1beta1StudySpecParameterSpecScaleType fromValue(
    String value,
  ) => switch (value) {
    "SCALE_TYPE_UNSPECIFIED" => .scaleTypeUnspecified,
    "UNIT_LINEAR_SCALE" => .unitLinearScale,
    "UNIT_LOG_SCALE" => .unitLogScale,
    "UNIT_REVERSE_LOG_SCALE" => .unitReverseLogScale,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAiplatformV1beta1StudySpecParameterSpecScaleType value: $value',
    ),
  };
}
