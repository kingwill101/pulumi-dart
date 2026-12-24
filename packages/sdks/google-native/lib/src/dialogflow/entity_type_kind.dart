import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Indicates the kind of entity type.
enum EntityTypeKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  kindUnspecified("KIND_UNSPECIFIED"),
  kindMap("KIND_MAP"),
  kindList("KIND_LIST"),
  kindRegexp("KIND_REGEXP");

  static EntityTypeKind fromValue(String value) => switch (value) {
    "KIND_UNSPECIFIED" => .kindUnspecified,
    "KIND_MAP" => .kindMap,
    "KIND_LIST" => .kindList,
    "KIND_REGEXP" => .kindRegexp,
    _ => throw ArgumentError('Unknown EntityTypeKind value: $value'),
  };
}
