import 'package:pulumi/pulumi.dart' as pulumi;

/// Managed identity type.
enum ManagedIdentityTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned");

  static ManagedIdentityTypes fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    _ => throw ArgumentError('Unknown ManagedIdentityTypes value: $value'),
  };
}
