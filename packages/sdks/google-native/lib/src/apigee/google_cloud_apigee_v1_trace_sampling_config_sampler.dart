import 'package:pulumi/pulumi.dart' as pulumi;

/// Sampler of distributed tracing. OFF is the default value.
enum GoogleCloudApigeeV1TraceSamplingConfigSampler(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  samplerUnspecified("SAMPLER_UNSPECIFIED"),
  off("OFF"),
  probability("PROBABILITY");

  static GoogleCloudApigeeV1TraceSamplingConfigSampler fromValue(
    String value,
  ) => switch (value) {
    "SAMPLER_UNSPECIFIED" => .samplerUnspecified,
    "OFF" => .off,
    "PROBABILITY" => .probability,
    _ => throw ArgumentError(
      'Unknown GoogleCloudApigeeV1TraceSamplingConfigSampler value: $value',
    ),
  };
}
