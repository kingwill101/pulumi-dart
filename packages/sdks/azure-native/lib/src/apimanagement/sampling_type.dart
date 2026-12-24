import 'package:pulumi/pulumi.dart' as pulumi;

/// Sampling type.
enum SamplingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFixed("fixed");

  static SamplingType fromValue(String value) => switch (value) {
    "fixed" => .valueFixed,
    _ => throw ArgumentError('Unknown SamplingType value: $value'),
  };
}
