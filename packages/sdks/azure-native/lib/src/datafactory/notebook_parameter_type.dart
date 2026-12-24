import 'package:pulumi/pulumi.dart' as pulumi;

/// Notebook parameter type.
enum NotebookParameterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  string_("string"),
  int_("int"),
  float("float"),
  bool_("bool");

  static NotebookParameterType fromValue(String value) => switch (value) {
    "string" => .string_,
    "int" => .int_,
    "float" => .float,
    "bool" => .bool_,
    _ => throw ArgumentError('Unknown NotebookParameterType value: $value'),
  };
}
