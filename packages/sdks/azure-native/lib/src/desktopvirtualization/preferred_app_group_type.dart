import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of preferred application group type, default to Desktop Application Group
enum PreferredAppGroupType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueDesktop("Desktop"),
  valueRailApplications("RailApplications");

  static PreferredAppGroupType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Desktop" => .valueDesktop,
    "RailApplications" => .valueRailApplications,
    _ => throw ArgumentError('Unknown PreferredAppGroupType value: $value'),
  };
}
