import 'package:pulumi/pulumi.dart' as pulumi;

/// Auth Type
enum AuthType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAnonymous("Anonymous"),
  valueUserCredentials("UserCredentials"),
  valueSystemIdentity("SystemIdentity"),
  valueUserAssigned("UserAssigned");

  static AuthType fromValue(String value) => switch (value) {
    "Anonymous" => .valueAnonymous,
    "UserCredentials" => .valueUserCredentials,
    "SystemIdentity" => .valueSystemIdentity,
    "UserAssigned" => .valueUserAssigned,
    _ => throw ArgumentError('Unknown AuthType value: $value'),
  };
}
