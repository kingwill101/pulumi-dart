import 'package:pulumi/pulumi.dart' as pulumi;

/// The status.
enum ServiceStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  active("Active"),
  inactive("Inactive");

  static ServiceStatus fromValue(String value) => switch (value) {
    "Active" => .active,
    "Inactive" => .inactive,
    _ => throw ArgumentError('Unknown ServiceStatus value: $value'),
  };
}
