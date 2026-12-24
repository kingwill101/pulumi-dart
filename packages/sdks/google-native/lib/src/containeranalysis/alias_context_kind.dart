import 'package:pulumi/pulumi.dart' as pulumi;

/// The alias kind.
enum AliasContextKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  kindUnspecified("KIND_UNSPECIFIED"),
  fixed("FIXED"),
  movable("MOVABLE"),
  other("OTHER");

  static AliasContextKind fromValue(String value) => switch (value) {
    "KIND_UNSPECIFIED" => .kindUnspecified,
    "FIXED" => .fixed,
    "MOVABLE" => .movable,
    "OTHER" => .other,
    _ => throw ArgumentError('Unknown AliasContextKind value: $value'),
  };
}
