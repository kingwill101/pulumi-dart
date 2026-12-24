import 'package:pulumi/pulumi.dart' as pulumi;

/// The location where this mapping applies.
enum InputMappingLocationDeploymentmanagerV2beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  path("PATH"),
  query("QUERY"),
  body("BODY"),
  header("HEADER");

  static InputMappingLocationDeploymentmanagerV2beta fromValue(String value) =>
      switch (value) {
        "UNKNOWN" => .unknown,
        "PATH" => .path,
        "QUERY" => .query,
        "BODY" => .body,
        "HEADER" => .header,
        _ => throw ArgumentError(
          'Unknown InputMappingLocationDeploymentmanagerV2beta value: $value',
        ),
      };
}
