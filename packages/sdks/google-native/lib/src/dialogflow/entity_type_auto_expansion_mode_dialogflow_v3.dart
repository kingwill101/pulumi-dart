import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether the entity type can be automatically expanded.
enum EntityTypeAutoExpansionModeDialogflowV3(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  autoExpansionModeUnspecified("AUTO_EXPANSION_MODE_UNSPECIFIED"),
  autoExpansionModeDefault("AUTO_EXPANSION_MODE_DEFAULT");

  static EntityTypeAutoExpansionModeDialogflowV3 fromValue(String value) =>
      switch (value) {
        "AUTO_EXPANSION_MODE_UNSPECIFIED" => .autoExpansionModeUnspecified,
        "AUTO_EXPANSION_MODE_DEFAULT" => .autoExpansionModeDefault,
        _ => throw ArgumentError(
          'Unknown EntityTypeAutoExpansionModeDialogflowV3 value: $value',
        ),
      };
}
