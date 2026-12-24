import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether or not to use a customer managed key when encrypting data at rest
enum CustomerManagedKeys(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static CustomerManagedKeys fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown CustomerManagedKeys value: $value'),
  };
}
