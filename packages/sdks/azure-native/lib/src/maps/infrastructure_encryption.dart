import 'package:pulumi/pulumi.dart' as pulumi;

/// (Optional) Discouraged to include in resource definition. Only needed where it is possible to disable platform (AKA infrastructure) encryption. Azure SQL TDE is an example of this. Values are enabled and disabled.
enum InfrastructureEncryption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("enabled"),
  valueDisabled("disabled");

  static InfrastructureEncryption fromValue(String value) => switch (value) {
    "enabled" => .valueEnabled,
    "disabled" => .valueDisabled,
    _ => throw ArgumentError('Unknown InfrastructureEncryption value: $value'),
  };
}
