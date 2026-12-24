import 'package:pulumi/pulumi.dart' as pulumi;

/// Specify what to do with extra properties when executing a request.
enum ValidationOptionsUndeclaredPropertiesDeploymentmanagerV2beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  include("INCLUDE"),
  ignore("IGNORE"),
  includeWithWarnings("INCLUDE_WITH_WARNINGS"),
  ignoreWithWarnings("IGNORE_WITH_WARNINGS"),
  fail("FAIL");

  static ValidationOptionsUndeclaredPropertiesDeploymentmanagerV2beta fromValue(
    String value,
  ) => switch (value) {
    "UNKNOWN" => .unknown,
    "INCLUDE" => .include,
    "IGNORE" => .ignore,
    "INCLUDE_WITH_WARNINGS" => .includeWithWarnings,
    "IGNORE_WITH_WARNINGS" => .ignoreWithWarnings,
    "FAIL" => .fail,
    _ => throw ArgumentError(
      'Unknown ValidationOptionsUndeclaredPropertiesDeploymentmanagerV2beta value: $value',
    ),
  };
}
