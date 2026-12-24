import 'package:pulumi/pulumi.dart' as pulumi;

/// How the parameter should be scaled. Leave unset for categorical parameters.
enum GoogleCloudMlV1StudyConfigParameterSpecScaleType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  scaleTypeUnspecified("SCALE_TYPE_UNSPECIFIED"),
  unitLinearScale("UNIT_LINEAR_SCALE"),
  unitLogScale("UNIT_LOG_SCALE"),
  unitReverseLogScale("UNIT_REVERSE_LOG_SCALE");

  static GoogleCloudMlV1StudyConfigParameterSpecScaleType fromValue(
    String value,
  ) => switch (value) {
    "SCALE_TYPE_UNSPECIFIED" => .scaleTypeUnspecified,
    "UNIT_LINEAR_SCALE" => .unitLinearScale,
    "UNIT_LOG_SCALE" => .unitLogScale,
    "UNIT_REVERSE_LOG_SCALE" => .unitReverseLogScale,
    _ => throw ArgumentError(
      'Unknown GoogleCloudMlV1StudyConfigParameterSpecScaleType value: $value',
    ),
  };
}
