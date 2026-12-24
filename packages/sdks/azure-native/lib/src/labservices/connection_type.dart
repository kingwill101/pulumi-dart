import 'package:pulumi/pulumi.dart' as pulumi;

/// The enabled access level for Web Access over SSH.
enum ConnectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePublic("Public"),
  valuePrivate("Private"),
  valueNone("None");

  static ConnectionType fromValue(String value) => switch (value) {
    "Public" => .valuePublic,
    "Private" => .valuePrivate,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown ConnectionType value: $value'),
  };
}
