import 'package:pulumi/pulumi.dart' as pulumi;

/// The signing or hashing algorithm.
enum HashingAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueNone("None"),
  valueMD5("MD5"),
  valueSHA1("SHA1"),
  valueSHA2256("SHA2256"),
  valueSHA2384("SHA2384"),
  valueSHA2512("SHA2512");

  static HashingAlgorithm fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "None" => .valueNone,
    "MD5" => .valueMD5,
    "SHA1" => .valueSHA1,
    "SHA2256" => .valueSHA2256,
    "SHA2384" => .valueSHA2384,
    "SHA2512" => .valueSHA2512,
    _ => throw ArgumentError('Unknown HashingAlgorithm value: $value'),
  };
}
