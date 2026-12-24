import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of identity used for orchestrator cluster. Type 'SystemAssigned' will use an implicitly created identity orchestrator clusters
enum ResourceIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned"),
  valueNone("None");

  static ResourceIdentityType fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown ResourceIdentityType value: $value'),
  };
}
