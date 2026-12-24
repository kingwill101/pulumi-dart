import 'package:pulumi/pulumi.dart' as pulumi;

/// Customize how deployment manager will validate the resource against schema errors.
enum ValidationOptionsSchemaValidationDeploymentmanagerV2beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  ignore("IGNORE"),
  ignoreWithWarnings("IGNORE_WITH_WARNINGS"),
  fail("FAIL");

  static ValidationOptionsSchemaValidationDeploymentmanagerV2beta fromValue(
    String value,
  ) => switch (value) {
    "UNKNOWN" => .unknown,
    "IGNORE" => .ignore,
    "IGNORE_WITH_WARNINGS" => .ignoreWithWarnings,
    "FAIL" => .fail,
    _ => throw ArgumentError(
      'Unknown ValidationOptionsSchemaValidationDeploymentmanagerV2beta value: $value',
    ),
  };
}
