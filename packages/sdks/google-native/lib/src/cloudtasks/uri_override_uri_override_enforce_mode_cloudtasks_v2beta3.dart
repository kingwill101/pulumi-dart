import 'package:pulumi/pulumi.dart' as pulumi;

/// URI Override Enforce Mode When specified, determines the Target UriOverride mode. If not specified, it defaults to ALWAYS.
enum UriOverrideUriOverrideEnforceModeCloudtasksV2beta3(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  uriOverrideEnforceModeUnspecified("URI_OVERRIDE_ENFORCE_MODE_UNSPECIFIED"),
  ifNotExists("IF_NOT_EXISTS"),
  always("ALWAYS");

  static UriOverrideUriOverrideEnforceModeCloudtasksV2beta3 fromValue(
    String value,
  ) => switch (value) {
    "URI_OVERRIDE_ENFORCE_MODE_UNSPECIFIED" =>
      .uriOverrideEnforceModeUnspecified,
    "IF_NOT_EXISTS" => .ifNotExists,
    "ALWAYS" => .always,
    _ => throw ArgumentError(
      'Unknown UriOverrideUriOverrideEnforceModeCloudtasksV2beta3 value: $value',
    ),
  };
}
