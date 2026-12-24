import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. How the parameter should be scaled to the hypercube. Leave unset for categorical parameters. Some kind of scaling is strongly recommended for real or integral parameters (e.g., `UNIT_LINEAR_SCALE`).
enum GoogleCloudMlV1ParameterSpecScaleType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("NONE"),
  unitLinearScale("UNIT_LINEAR_SCALE"),
  unitLogScale("UNIT_LOG_SCALE"),
  unitReverseLogScale("UNIT_REVERSE_LOG_SCALE");

  static GoogleCloudMlV1ParameterSpecScaleType fromValue(String value) =>
      switch (value) {
        "NONE" => .none,
        "UNIT_LINEAR_SCALE" => .unitLinearScale,
        "UNIT_LOG_SCALE" => .unitLogScale,
        "UNIT_REVERSE_LOG_SCALE" => .unitReverseLogScale,
        _ => throw ArgumentError(
          'Unknown GoogleCloudMlV1ParameterSpecScaleType value: $value',
        ),
      };
}
