import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameter type.
enum ParameterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  object_("Object"),
  string_("String"),
  int_("Int"),
  float("Float"),
  bool_("Bool"),
  array("Array"),
  secureString("SecureString");

  static ParameterType fromValue(String value) => switch (value) {
    "Object" => .object_,
    "String" => .string_,
    "Int" => .int_,
    "Float" => .float,
    "Bool" => .bool_,
    "Array" => .array,
    "SecureString" => .secureString,
    _ => throw ArgumentError('Unknown ParameterType value: $value'),
  };
}
