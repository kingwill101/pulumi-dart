import 'package:pulumi/pulumi.dart' as pulumi;

/// Variable type.
enum VariableType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  string_("String"),
  bool_("Bool"),
  array("Array");

  static VariableType fromValue(String value) => switch (value) {
    "String" => .string_,
    "Bool" => .bool_,
    "Array" => .array,
    _ => throw ArgumentError('Unknown VariableType value: $value'),
  };
}
