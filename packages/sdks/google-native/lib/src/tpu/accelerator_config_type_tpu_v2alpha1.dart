import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Type of TPU.
enum AcceleratorConfigTypeTpuV2alpha1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  v2("V2"),
  v3("V3"),
  v4("V4");

  static AcceleratorConfigTypeTpuV2alpha1 fromValue(String value) =>
      switch (value) {
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        "V2" => .v2,
        "V3" => .v3,
        "V4" => .v4,
        _ => throw ArgumentError(
          'Unknown AcceleratorConfigTypeTpuV2alpha1 value: $value',
        ),
      };
}
