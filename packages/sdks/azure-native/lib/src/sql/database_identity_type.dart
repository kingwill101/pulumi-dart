import 'package:pulumi/pulumi.dart' as pulumi;

/// The identity type
enum DatabaseIdentityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueUserAssigned("UserAssigned");

  static DatabaseIdentityType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "UserAssigned" => .valueUserAssigned,
    _ => throw ArgumentError('Unknown DatabaseIdentityType value: $value'),
  };
}
