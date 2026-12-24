import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed identity type to use for accessing encryption key Url.
enum Type(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  systemAssigned("SystemAssigned"),
  userAssigned("UserAssigned");

  static Type fromValue(String value) => switch (value) {
    "SystemAssigned" => .systemAssigned,
    "UserAssigned" => .userAssigned,
    _ => throw ArgumentError('Unknown Type value: $value'),
  };
}
