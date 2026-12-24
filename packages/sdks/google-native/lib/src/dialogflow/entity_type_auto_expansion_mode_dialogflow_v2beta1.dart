import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Indicates whether the entity type can be automatically expanded.
enum EntityTypeAutoExpansionModeDialogflowV2beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  autoExpansionModeUnspecified("AUTO_EXPANSION_MODE_UNSPECIFIED"),
  autoExpansionModeDefault("AUTO_EXPANSION_MODE_DEFAULT");

  static EntityTypeAutoExpansionModeDialogflowV2beta1 fromValue(String value) =>
      switch (value) {
        "AUTO_EXPANSION_MODE_UNSPECIFIED" => .autoExpansionModeUnspecified,
        "AUTO_EXPANSION_MODE_DEFAULT" => .autoExpansionModeDefault,
        _ => throw ArgumentError(
          'Unknown EntityTypeAutoExpansionModeDialogflowV2beta1 value: $value',
        ),
      };
}
