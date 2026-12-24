import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Scale tier of the hardware used for notebook execution. DEPRECATED Will be discontinued. As right now only CUSTOM is supported.
enum ExecutionTemplateScaleTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  scaleTierUnspecified("SCALE_TIER_UNSPECIFIED"),
  basic("BASIC"),
  standard1("STANDARD_1"),
  premium1("PREMIUM_1"),
  basicGpu("BASIC_GPU"),
  basicTpu("BASIC_TPU"),
  custom("CUSTOM");

  static ExecutionTemplateScaleTier fromValue(String value) => switch (value) {
    "SCALE_TIER_UNSPECIFIED" => .scaleTierUnspecified,
    "BASIC" => .basic,
    "STANDARD_1" => .standard1,
    "PREMIUM_1" => .premium1,
    "BASIC_GPU" => .basicGpu,
    "BASIC_TPU" => .basicTpu,
    "CUSTOM" => .custom,
    _ => throw ArgumentError(
      'Unknown ExecutionTemplateScaleTier value: $value',
    ),
  };
}
