import 'package:pulumi/pulumi.dart' as pulumi;

/// The signing algorithm.
enum SigningAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueDefault("Default"),
  valueSHA1("SHA1"),
  valueSHA2256("SHA2256"),
  valueSHA2384("SHA2384"),
  valueSHA2512("SHA2512");

  static SigningAlgorithm fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "Default" => .valueDefault,
    "SHA1" => .valueSHA1,
    "SHA2256" => .valueSHA2256,
    "SHA2384" => .valueSHA2384,
    "SHA2512" => .valueSHA2512,
    _ => throw ArgumentError('Unknown SigningAlgorithm value: $value'),
  };
}
