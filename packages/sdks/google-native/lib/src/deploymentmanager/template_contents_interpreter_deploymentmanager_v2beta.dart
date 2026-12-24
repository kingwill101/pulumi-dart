import 'package:pulumi/pulumi.dart' as pulumi;

/// Which interpreter (python or jinja) should be used during expansion.
enum TemplateContentsInterpreterDeploymentmanagerV2beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unknownInterpreter("UNKNOWN_INTERPRETER"),
  python("PYTHON"),
  jinja("JINJA");

  static TemplateContentsInterpreterDeploymentmanagerV2beta fromValue(
    String value,
  ) => switch (value) {
    "UNKNOWN_INTERPRETER" => .unknownInterpreter,
    "PYTHON" => .python,
    "JINJA" => .jinja,
    _ => throw ArgumentError(
      'Unknown TemplateContentsInterpreterDeploymentmanagerV2beta value: $value',
    ),
  };
}
