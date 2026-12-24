import 'package:pulumi/pulumi.dart' as pulumi;

/// The regionality.
enum Regionality(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  global("Global"),
  regional("Regional");

  static Regionality fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "Global" => .global,
    "Regional" => .regional,
    _ => throw ArgumentError('Unknown Regionality value: $value'),
  };
}
