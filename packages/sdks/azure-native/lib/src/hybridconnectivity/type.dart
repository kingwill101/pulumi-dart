import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of endpoint.
enum Type(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("default"),
  custom("custom");

  static Type fromValue(String value) => switch (value) {
    "default" => .default_,
    "custom" => .custom,
    _ => throw ArgumentError('Unknown Type value: $value'),
  };
}
