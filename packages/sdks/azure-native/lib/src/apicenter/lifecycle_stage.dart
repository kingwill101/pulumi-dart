import 'package:pulumi/pulumi.dart' as pulumi;

/// Current lifecycle stage of the API.
enum LifecycleStage(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  design("design"),
  development("development"),
  testing("testing"),
  preview("preview"),
  production("production"),
  deprecated("deprecated"),
  retired("retired");

  static LifecycleStage fromValue(String value) => switch (value) {
    "design" => .design,
    "development" => .development,
    "testing" => .testing,
    "preview" => .preview,
    "production" => .production,
    "deprecated" => .deprecated,
    "retired" => .retired,
    _ => throw ArgumentError('Unknown LifecycleStage value: $value'),
  };
}
