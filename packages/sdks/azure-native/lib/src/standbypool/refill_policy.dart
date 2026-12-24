import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies refill policy of the pool.
enum RefillPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  always("always");

  static RefillPolicy fromValue(String value) => switch (value) {
    "always" => .always,
    _ => throw ArgumentError('Unknown RefillPolicy value: $value'),
  };
}
