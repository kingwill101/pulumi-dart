import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Indicates whether the additional data should override or supplement the custom entity type definition.
enum SessionEntityTypeEntityOverrideModeDialogflowV3beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  entityOverrideModeUnspecified("ENTITY_OVERRIDE_MODE_UNSPECIFIED"),
  entityOverrideModeOverride("ENTITY_OVERRIDE_MODE_OVERRIDE"),
  entityOverrideModeSupplement("ENTITY_OVERRIDE_MODE_SUPPLEMENT");

  static SessionEntityTypeEntityOverrideModeDialogflowV3beta1 fromValue(
    String value,
  ) => switch (value) {
    "ENTITY_OVERRIDE_MODE_UNSPECIFIED" => .entityOverrideModeUnspecified,
    "ENTITY_OVERRIDE_MODE_OVERRIDE" => .entityOverrideModeOverride,
    "ENTITY_OVERRIDE_MODE_SUPPLEMENT" => .entityOverrideModeSupplement,
    _ => throw ArgumentError(
      'Unknown SessionEntityTypeEntityOverrideModeDialogflowV3beta1 value: $value',
    ),
  };
}
