import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Indicates whether the entity type can be automatically expanded.
enum EntityTypeAutoExpansionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  autoExpansionModeUnspecified("AUTO_EXPANSION_MODE_UNSPECIFIED"),
  autoExpansionModeDefault("AUTO_EXPANSION_MODE_DEFAULT");

  static EntityTypeAutoExpansionMode fromValue(String value) => switch (value) {
    "AUTO_EXPANSION_MODE_UNSPECIFIED" => .autoExpansionModeUnspecified,
    "AUTO_EXPANSION_MODE_DEFAULT" => .autoExpansionModeDefault,
    _ => throw ArgumentError(
      'Unknown EntityTypeAutoExpansionMode value: $value',
    ),
  };
}
