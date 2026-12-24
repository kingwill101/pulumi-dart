import 'package:pulumi/pulumi.dart' as pulumi;

/// Which interpreter (python or jinja) should be used during expansion.
enum TemplateContentsInterpreter(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknownInterpreter("UNKNOWN_INTERPRETER"),
  python("PYTHON"),
  jinja("JINJA");

  static TemplateContentsInterpreter fromValue(String value) => switch (value) {
    "UNKNOWN_INTERPRETER" => .unknownInterpreter,
    "PYTHON" => .python,
    "JINJA" => .jinja,
    _ => throw ArgumentError(
      'Unknown TemplateContentsInterpreter value: $value',
    ),
  };
}
