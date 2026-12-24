import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the identity type of the Datadog Monitor. At this time the only allowed value is 'SystemAssigned'.
enum ManagedIdentityTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSystemAssigned("SystemAssigned"),
  valueUserAssigned("UserAssigned");

  static ManagedIdentityTypes fromValue(String value) => switch (value) {
    "SystemAssigned" => .valueSystemAssigned,
    "UserAssigned" => .valueUserAssigned,
    _ => throw ArgumentError('Unknown ManagedIdentityTypes value: $value'),
  };
}
