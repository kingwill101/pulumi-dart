import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum to indicate the mode of resource creation.
enum CreateMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valueRestore("Restore");

  static CreateMode fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "Restore" => .valueRestore,
    _ => throw ArgumentError('Unknown CreateMode value: $value'),
  };
}
