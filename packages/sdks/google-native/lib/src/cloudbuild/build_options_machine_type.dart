import 'package:pulumi/pulumi.dart' as pulumi;

/// Compute Engine machine type on which to run the build.
enum BuildOptionsMachineType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  n1Highcpu8("N1_HIGHCPU_8"),
  n1Highcpu32("N1_HIGHCPU_32"),
  e2Highcpu8("E2_HIGHCPU_8"),
  e2Highcpu32("E2_HIGHCPU_32"),
  e2Medium("E2_MEDIUM");

  static BuildOptionsMachineType fromValue(String value) => switch (value) {
    "UNSPECIFIED" => .unspecified,
    "N1_HIGHCPU_8" => .n1Highcpu8,
    "N1_HIGHCPU_32" => .n1Highcpu32,
    "E2_HIGHCPU_8" => .e2Highcpu8,
    "E2_HIGHCPU_32" => .e2Highcpu32,
    "E2_MEDIUM" => .e2Medium,
    _ => throw ArgumentError('Unknown BuildOptionsMachineType value: $value'),
  };
}
