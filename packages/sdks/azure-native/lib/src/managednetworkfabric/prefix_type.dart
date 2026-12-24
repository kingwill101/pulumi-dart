import 'package:pulumi/pulumi.dart' as pulumi;

/// IP Prefix Type that needs to be matched.
enum PrefixType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePrefix("Prefix"),
  valueLongestPrefix("LongestPrefix");

  static PrefixType fromValue(String value) => switch (value) {
    "Prefix" => .valuePrefix,
    "LongestPrefix" => .valueLongestPrefix,
    _ => throw ArgumentError('Unknown PrefixType value: $value'),
  };
}
