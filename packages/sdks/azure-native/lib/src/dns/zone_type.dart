import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of this DNS zone (Public or Private).
enum ZoneType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePublic("Public"),
  valuePrivate("Private");

  static ZoneType fromValue(String value) => switch (value) {
    "Public" => .valuePublic,
    "Private" => .valuePrivate,
    _ => throw ArgumentError('Unknown ZoneType value: $value'),
  };
}
