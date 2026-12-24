import 'package:pulumi/pulumi.dart' as pulumi;

/// The alias kind.
enum AliasContextKindContaineranalysisV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  kindUnspecified("KIND_UNSPECIFIED"),
  fixed("FIXED"),
  movable("MOVABLE"),
  other("OTHER");

  static AliasContextKindContaineranalysisV1beta1 fromValue(String value) =>
      switch (value) {
        "KIND_UNSPECIFIED" => .kindUnspecified,
        "FIXED" => .fixed,
        "MOVABLE" => .movable,
        "OTHER" => .other,
        _ => throw ArgumentError(
          'Unknown AliasContextKindContaineranalysisV1beta1 value: $value',
        ),
      };
}
