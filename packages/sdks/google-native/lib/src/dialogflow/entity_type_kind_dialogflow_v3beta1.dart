import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Indicates the kind of entity type.
enum EntityTypeKindDialogflowV3beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  kindUnspecified("KIND_UNSPECIFIED"),
  kindMap("KIND_MAP"),
  kindList("KIND_LIST"),
  kindRegexp("KIND_REGEXP");

  static EntityTypeKindDialogflowV3beta1 fromValue(String value) =>
      switch (value) {
        "KIND_UNSPECIFIED" => .kindUnspecified,
        "KIND_MAP" => .kindMap,
        "KIND_LIST" => .kindList,
        "KIND_REGEXP" => .kindRegexp,
        _ => throw ArgumentError(
          'Unknown EntityTypeKindDialogflowV3beta1 value: $value',
        ),
      };
}
