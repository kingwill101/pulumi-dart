import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether the configuration store need to be recovered.
enum CreateMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRecover("Recover"),
  valueDefault("Default");

  static CreateMode fromValue(String value) => switch (value) {
    "Recover" => .valueRecover,
    "Default" => .valueDefault,
    _ => throw ArgumentError('Unknown CreateMode value: $value'),
  };
}
