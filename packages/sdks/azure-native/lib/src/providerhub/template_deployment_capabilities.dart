import 'package:pulumi/pulumi.dart' as pulumi;

/// The capabilities.
enum TemplateDeploymentCapabilities(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  preflight("Preflight");

  static TemplateDeploymentCapabilities fromValue(String value) =>
      switch (value) {
        "Default" => .default_,
        "Preflight" => .preflight,
        _ => throw ArgumentError(
          'Unknown TemplateDeploymentCapabilities value: $value',
        ),
      };
}
