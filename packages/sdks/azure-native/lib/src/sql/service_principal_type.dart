import 'package:pulumi/pulumi.dart' as pulumi;

/// Service principal type.
enum ServicePrincipalType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSystemAssigned("SystemAssigned");

  static ServicePrincipalType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "SystemAssigned" => .valueSystemAssigned,
    _ => throw ArgumentError('Unknown ServicePrincipalType value: $value'),
  };
}
