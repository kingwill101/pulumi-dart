import 'package:pulumi/pulumi.dart' as pulumi;

/// Sets the frequency at which data is written to disk. Defaults to '1s', meaning 'every second'. Note that the 'always' setting is deprecated, because of its performance impact.
enum AofFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  value1s("1s"),
  valueAlways("always");

  static AofFrequency fromValue(String value) => switch (value) {
    "1s" => .value1s,
    "always" => .valueAlways,
    _ => throw ArgumentError('Unknown AofFrequency value: $value'),
  };
}
