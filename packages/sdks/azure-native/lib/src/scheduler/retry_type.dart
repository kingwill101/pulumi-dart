import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the retry strategy to be used.
enum RetryType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueFixed("Fixed");

  static RetryType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Fixed" => .valueFixed,
    _ => throw ArgumentError('Unknown RetryType value: $value'),
  };
}
