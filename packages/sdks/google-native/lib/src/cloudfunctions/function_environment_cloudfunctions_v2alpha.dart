import 'package:pulumi/pulumi.dart' as pulumi;

/// Describe whether the function is 1st Gen or 2nd Gen.
enum FunctionEnvironmentCloudfunctionsV2alpha(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  environmentUnspecified("ENVIRONMENT_UNSPECIFIED"),
  gen1("GEN_1"),
  gen2("GEN_2");

  static FunctionEnvironmentCloudfunctionsV2alpha fromValue(String value) =>
      switch (value) {
        "ENVIRONMENT_UNSPECIFIED" => .environmentUnspecified,
        "GEN_1" => .gen1,
        "GEN_2" => .gen2,
        _ => throw ArgumentError(
          'Unknown FunctionEnvironmentCloudfunctionsV2alpha value: $value',
        ),
      };
}
