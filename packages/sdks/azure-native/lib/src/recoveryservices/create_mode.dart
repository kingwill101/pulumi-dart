import 'package:pulumi/pulumi.dart' as pulumi;

/// Create mode to indicate recovery of existing soft deleted data source or creation of new data source.
enum CreateMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueDefault("Default"),
  valueRecover("Recover");

  static CreateMode fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "Default" => .valueDefault,
    "Recover" => .valueRecover,
    _ => throw ArgumentError('Unknown CreateMode value: $value'),
  };
}
