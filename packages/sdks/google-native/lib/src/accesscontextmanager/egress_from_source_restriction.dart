import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether to enforce traffic restrictions based on `sources` field. If the `sources` fields is non-empty, then this field must be set to `SOURCE_RESTRICTION_ENABLED`.
enum EgressFromSourceRestriction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sourceRestrictionUnspecified("SOURCE_RESTRICTION_UNSPECIFIED"),
  sourceRestrictionEnabled("SOURCE_RESTRICTION_ENABLED"),
  sourceRestrictionDisabled("SOURCE_RESTRICTION_DISABLED");

  static EgressFromSourceRestriction fromValue(String value) => switch (value) {
    "SOURCE_RESTRICTION_UNSPECIFIED" => .sourceRestrictionUnspecified,
    "SOURCE_RESTRICTION_ENABLED" => .sourceRestrictionEnabled,
    "SOURCE_RESTRICTION_DISABLED" => .sourceRestrictionDisabled,
    _ => throw ArgumentError(
      'Unknown EgressFromSourceRestriction value: $value',
    ),
  };
}
